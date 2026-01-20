-- 1. สร้างตารางหน่วยงาน (Agencies)
CREATE TABLE IF NOT EXISTS public.agencies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    logo_url TEXT,
    line_oa_id TEXT, -- เพิ่ม ID ของ LINE OA (e.g., @songkhaoduan)
    line_channel_access_token TEXT, -- สำหรับส่ง Messaging API
    line_channel_secret TEXT, -- สำหรับยืนยัน Webhook
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. สร้างตารางโปรไฟล์ผู้ใช้ (Profiles)
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT,
    phone TEXT,
    full_name TEXT,
    avatar_url TEXT,
    role TEXT CHECK (role IN ('superadmin', 'admin', 'user', 'reporter')),
    agency_id UUID REFERENCES public.agencies(id),
    -- เก็บสิทธิ์เมนูที่อนุญาตให้เข้าถึงเป็น JSON (เช่น ["news", "ads", "reports"])
    permissions JSONB DEFAULT '["news"]'::jsonb, 
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

/*
รายการเมนูมาตรฐาน (Menu IDs):
- 'news': เขียน/จัดการข่าว
- 'ads': จัดการโฆษณา (เฉพาะระดับหน่วยงาน)
- 'users': จัดการสมาชิกในหน่วยงาน (เฉพาะ Admin)
- 'rankings': ดูรายงาน/อันดับ
- 'settings': ตั้งค่าโปรไฟล์/หน่วยงาน
*/

-- 3. สร้างตารางหมวดหมู่ข่าว (Categories)
CREATE TABLE IF NOT EXISTS public.categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    slug TEXT UNIQUE NOT NULL
);

-- 4. สร้างตารางข่าว (News)
CREATE TABLE IF NOT EXISTS public.news (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    thumbnail_url TEXT,
    author_id UUID REFERENCES public.profiles(id),
    agency_id UUID REFERENCES public.agencies(id),
    status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'published', 'rejected')),
    views_count INTEGER DEFAULT 0,
    shares_count INTEGER DEFAULT 0, -- เพิ่มการเก็บยอดแชร์
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4.0 ตารางเชื่อมโยง ข่าว กับ หมวดหมู่ (Many-to-Many)
-- 1 ข่าวติดได้หลายหมวดหมู่ (สูงสุดแนะนำ 10 ในฝั่ง UI)
CREATE TABLE IF NOT EXISTS public.news_categories (
    news_id UUID REFERENCES public.news(id) ON DELETE CASCADE,
    category_id UUID REFERENCES public.categories(id) ON DELETE CASCADE,
    PRIMARY KEY (news_id, category_id)
);

-- เพิ่มหมวดหมู่ข่าว 100 รายการ
INSERT INTO public.categories (name, slug) VALUES
('การเมือง', 'politics'), ('เศรษฐกิจ', 'economy'), ('อาชญากรรม', 'crime'), ('บันเทิง', 'entertainment'), ('กีฬา', 'sports'),
('ต่างประเทศ', 'international'), ('เทคโนโลยี', 'technology'), ('วิทยาศาสตร์', 'science'), ('สุขภาพ', 'health'), ('การศึกษา', 'education'),
('สังคม', 'society'), ('สิ่งแวดล้อม', 'environment'), ('อสังหาริมทรัพย์', 'real-estate'), ('ยานยนต์', 'automotive'), ('ท่องเที่ยว', 'travel'),
('อาหาร', 'food'), ('แฟชั่น', 'fashion'), ('ศิลปะ', 'art'), ('ดนตรี', 'music'), ('ภาพยนตร์', 'movie'),
('ดวงชะตา', 'horoscope'), ('หวย', 'lottery'), ('เกษตรกรรม', 'agriculture'), ('ศาสนา', 'religion'), ('ประวัติศาสตร์', 'history'),
('ไลฟ์สไตล์', 'lifestyle'), ('ความงาม', 'beauty'), ('ไอที', 'it'), ('เกม', 'game'), ('การเงิน', 'finance'),
('การลงทุน', 'investment'), ('หุ้น', 'stock'), ('ประกันภัย', 'insurance'), ('สตาร์ทอัพ', 'startup'), ('เอสเอ็มอี', 'sme'),
('มาร์เก็ตติ้ง', 'marketing'), ('อีคอมเมิร์ซ', 'ecommerce'), ('ดิจิทัล', 'digital'), ('ความบันเทิง', 'leisure'), ('ถ่ายภาพ', 'photography'),
('วรรณกรรม', 'literature'), ('การสอน', 'teaching'), ('ภาษา', 'language'), ('จิตวิทยา', 'psychology'), ('ปรัชญา', 'philosophy'),
('ภูมิศาสตร์', 'geography'), ('ดาราศาสตร์', 'astronomy'), ('ชีววิทยา', 'biology'), ('เคมี', 'chemistry'), ('ฟิสิกส์', 'physics'),
('คณิตศาสตร์', 'mathematics'), ('วิศวกรรม', 'engineering'), ('กฎหมาย', 'law'), ('ทรัพยากรมนุษย์', 'hr'), ('โลจิสติกส์', 'logistics'),
('อุตสาหกรรม', 'industrial'), ('การผลิต', 'manufacturing'), ('อวกาศ', 'space'), ('หุ่นยนต์', 'robotics'), ('ปัญญาประดิษฐ์', 'ai'),
('บล็อกเชน', 'blockchain'), ('คริปโต', 'crypto'), ('ความมั่นคงไซเบอร์', 'cybersecurity'), ('ซอฟต์แวร์', 'software'), ('ฮาร์ดแวร์', 'hardware'),
('พลาซ่า', 'plaza'), ('ประกาศ', 'announcement'), ('ร้องทุกข์', 'complain'), ('อาสา', 'volunteer'), ('กิจกรรม', 'activity'),
('สัมมนา', 'seminar'), ('นิทรรศการ', 'exhibition'), ('งานแสดงสินค้า', 'trade-show'), ('รับสมัครงาน', 'job'), ('โปรโมชั่น', 'promotion'),
('ลดราคา', 'sale'), ('รีวิว', 'review'), ('แนะนำ', 'recommend'), ('พูดคุย', 'talk'), ('บทสัมภาษณ์', 'interview'),
('สารคดี', 'documentary'), ('เรื่องเล่า', 'story'), ('วีดีโอ', 'video'), ('พอดแคสต์', 'podcast'), ('ไลฟ์', 'live'),
('เบื้องหลัง', 'behind-the-scenes'), ('แรงบันดาลใจ', 'inspiration'), ('ความก้าวหน้า', 'progress'), ('วิกฤต', 'crisis'), ('การเปลี่ยนแปลง', 'change'),
('อนาคต', 'future'), ('อดีต', 'past'), ('ท้องถิ่น', 'local'), ('ชุมชน', 'community'), ('เยาวชน', 'youth'),
('ผู้สูงอายุ', 'senior'), ('สตรี', 'women'), ('ครอบครัว', 'family'), ('สัตว์เลี้ยง', 'pet'), ('บ้านและสวน', 'home-garden')
ON CONFLICT (slug) DO NOTHING;

-- 4.1 สร้าง View สำหรับจัดอันดับหน่วยงาน (ปรับปรุงเพื่อรองรับ Many-to-Many)
CREATE OR REPLACE VIEW public.agency_rankings AS
SELECT 
    a.id as agency_id,
    a.name as agency_name,
    a.logo_url,
    count(DISTINCT n.id) as total_news,
    sum(coalesce(n.views_count, 0)) as total_views,
    sum(coalesce(n.shares_count, 0)) as total_shares,
    (count(DISTINCT n.id) * 10 + sum(coalesce(n.views_count, 0)) + sum(coalesce(n.shares_count, 0)) * 5) as total_score
FROM public.agencies a
LEFT JOIN public.news n ON a.id = n.agency_id AND n.status = 'published'
GROUP BY a.id, a.name, a.logo_url
ORDER BY total_score DESC;

-- 4.2 สร้าง View สำหรับจัดอันดับนักเขียน (ปรับปรุงเพื่อรองรับ Many-to-Many)
CREATE OR REPLACE VIEW public.reporter_rankings AS
SELECT 
    p.id as reporter_id,
    p.full_name,
    p.avatar_url,
    a.name as agency_name,
    count(DISTINCT n.id) as total_news,
    sum(coalesce(n.views_count, 0)) as total_views,
    sum(coalesce(n.shares_count, 0)) as total_shares,
    (count(DISTINCT n.id) * 10 + sum(coalesce(n.views_count, 0)) + sum(coalesce(n.shares_count, 0)) * 5) as total_score
FROM public.profiles p
JOIN public.agencies a ON p.agency_id = a.id
LEFT JOIN public.news n ON p.id = n.author_id AND n.status = 'published'
WHERE p.role IN ('reporter', 'admin', 'user')
GROUP BY p.id, p.full_name, p.avatar_url, a.name
ORDER BY total_score DESC;

-- 5. สร้างตารางโฆษณา (Ads)
CREATE TABLE IF NOT EXISTS public.ads (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT,
    image_url TEXT NOT NULL,
    link_url TEXT,
    position TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

/*
============================================================
STORAGE BUCKETS SETUP (Do this in Supabase Dashboard)
1. 'avatars' - สำหรับรูปโปรไฟล์ (Public)
2. 'agency-logos' - สำหรับโลโก้หน่วยงาน (Public)
3. 'news-images' - สำหรับภาพข่าว (Public)
4. 'ads-banners' - สำหรับแบนเนอร์โฆษณา (Public)
============================================================
*/

-- ==========================================
-- ROW LEVEL SECURITY (RLS)
-- ==========================================

-- เปิดใช้งาน RLS
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.news ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ads ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.agencies ENABLE ROW LEVEL SECURITY;

-- นโยบายสำหรับ Profiles
CREATE POLICY "Public profiles are viewable by everyone" ON public.profiles
    FOR SELECT USING (true);

CREATE POLICY "Users can update own profile" ON public.profiles
    FOR UPDATE USING (auth.uid() = id);

-- นโยบายสำหรับ News (ตามเดิมแต่ปรับปรุงเล็กน้อย)
CREATE POLICY "Everyone can view published news" ON public.news
    FOR SELECT USING (status = 'published');

CREATE POLICY "Authors and Admins can view pending news" ON public.news
    FOR SELECT USING (
        auth.uid() = author_id OR 
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND (role = 'superadmin' OR (role = 'admin' AND agency_id = public.news.agency_id)))
    );

CREATE POLICY "Authorized roles can insert news" ON public.news
    FOR INSERT WITH CHECK (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role IN ('reporter', 'user', 'admin', 'superadmin'))
    );

-- นโยบายสำหรับ Ads (เฉพาะ Superadmin)
CREATE POLICY "Superadmin full access to ads" ON public.ads
    FOR ALL USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'superadmin')
    );

-- 6. สร้างตารางคอมเมนต์ (Comments)
CREATE TABLE IF NOT EXISTS public.comments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    news_id UUID REFERENCES public.news(id) ON DELETE CASCADE,
    user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. สร้างตารางบันทึกกิจกรรม (Audit Logs)
CREATE TABLE IF NOT EXISTS public.audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES public.profiles(id),
    action TEXT NOT NULL,
    target_id UUID,
    details JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- ROW LEVEL SECURITY (RLS) FOR NEW TABLES
-- ==========================================
ALTER TABLE public.comments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;

-- คอมเมนต์: ทุกคนดูได้ แต่เฉพาะเจ้าของที่ลง/ลบ/แก้ไขได้
CREATE POLICY "Anyone can view comments" ON public.comments FOR SELECT USING (true);
CREATE POLICY "Authenticated users can post comments" ON public.comments FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Owners can manage their comments" ON public.comments FOR ALL USING (auth.uid() = user_id);

-- Audit Logs: เฉพาะ Superadmin และ Admin หน่วยงานที่ดูได้ (Admin ดูเฉพาะของหน่วยงานตัวเอง)
CREATE POLICY "Superadmin views all logs" ON public.audit_logs FOR SELECT USING (
    EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'superadmin')
);

CREATE POLICY "Admins view agency logs" ON public.audit_logs FOR SELECT USING (
    EXISTS (
        SELECT 1 FROM public.profiles p 
        WHERE p.id = auth.uid() AND p.role = 'admin' 
        AND EXISTS (
             SELECT 1 FROM public.profiles target 
             WHERE target.id = public.audit_logs.user_id 
             AND target.agency_id = p.agency_id
        )
    )
);

