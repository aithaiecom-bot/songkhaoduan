# ส่งข่าวด่วน (SongKhaoDuan) - Admin Dashboard

ระบบจัดการข่าวสารและหน่วยงานพาร์ทเนอร์ สำหรับโครงการส่งข่าวด่วน

## 🛠 Tech Stack
- **Frontend**: React (Vite)
- **Styling**: Vanilla CSS + Framer Motion
- **Icons**: Lucide React
- **Backend**: Supabase (Auth, DB, Realtime, Storage)
- **AI Integration**: OpenAI API (for news improvement)

## ⚡️ คู่มือการพัฒนา (Developer Guides)
เรามีมาตรฐานการเขียนโค้ดสำหรับฟีเจอร์ต่างๆ เพื่อให้ AI และนักพัฒนาทำงานร่วมกันได้อย่างราบรื่น:

- [คู่มือการทำ Realtime Synchronization](./.agent/workflows/realtime-guide.md) - หลักการ Single Source of Truth และแนวทางการใช้ Prompt สั่ง AI

## 🚀 เริ่มต้นใช้งาน
1. ติดตั้ง Dependencies: `npm install`
2. รันโปรเจกต์ (Development): `npm run dev`
3. บิลด์โปรเจกต์ (Production): `npm run build`

## 📂 โครงสร้างโฟลเดอร์ที่สำคัญ
- `/src/pages/admin`: รวมหน้าจอจัดการระบบสำหรับ Superadmin และ Admin
- `/src/components`: คอมโพเนนต์ที่ใช้ร่วมกัน เช่น AdminLayout, LoadingSpinner
- `/src/utils`: ตัวช่วยจัดการ API และการเชื่อมต่อ Supabase
