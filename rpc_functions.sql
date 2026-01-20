-- ฟังก์ชันเพิ่มยอดวิว
CREATE OR REPLACE FUNCTION public.increment_views(news_id UUID)
RETURNS void AS $$
BEGIN
  UPDATE public.news
  SET views_count = views_count + 1
  WHERE id = news_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ฟังก์ชันเพิ่มยอดแชร์
CREATE OR REPLACE FUNCTION public.increment_shares(news_id UUID)
RETURNS void AS $$
BEGIN
  UPDATE public.news
  SET shares_count = shares_count + 1
  WHERE id = news_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
