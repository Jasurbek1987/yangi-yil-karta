YANGI YIL O‘YINI — ISHGA TUSHIRISH

1) Supabase.com saytida yangi loyiha yarating.
2) Project Settings → API bo‘limidan Project URL va anon/public key ni oling.
3) index.html faylini Notepad yoki VS Code bilan oching.
4) Quyidagi ikki qatorni topib o‘z qiymatlaringiz bilan almashtiring:
   const SUPABASE_URL = "PASTE_YOUR_SUPABASE_PROJECT_URL";
   const SUPABASE_ANON_KEY = "PASTE_YOUR_SUPABASE_ANON_KEY";
5) Supabase → SQL Editor → New query oynasiga schema.sql ichidagi kodni joylab Run bosing.
6) index.html faylini hostingga joylang (masalan, Netlify yoki Vercel). Shundan keyin bitta umumiy URL chiqadi.
7) URL'ni Telegram guruhga yuboring.

MUHIM CHEKLOVLAR:
- Bu boshlang‘ich versiya. Rasm fayllari JSON ichida data URL sifatida saqlanadi; juda katta rasmlar Supabase qator hajmini oshirishi mumkin. Rasmni kichikroq qilib (masalan, 1920x1080 JPG, 1-2 MB) yuklang.
- Ochiq demo SQL siyosati barcha tashrifchilarga bazadagi holatni o‘qish/yozish imkonini beradi. HTML ichidagi parollarni texnik bilimi bor odam ko‘rishi yoki chetlab o‘tishi mumkin. Haqiqiy maxfiylik, ishonchli admin huquqi va qat’iy bir martalik tanlov uchun Supabase Edge Function/server-side tekshiruv hamda foydalanuvchi autentifikatsiyasi kerak.
- Supabase bepul tarifida ham foydalanish va saqlash limitlari mavjud; “cheksiz” emas.
- Agar loyiha ochiq internetga qo‘yilsa, anon key maxfiy kalit emas, lekin RLS siyosatlari xavfsizlikni belgilaydi. Service role key'ni hech qachon HTML ichiga qo‘ymang.
- Hozirgi kod bir umumiy game-state JSON yozuvi bilan ishlaydi. Bir vaqtning o‘zida juda ko‘p yozuv bo‘lsa, oxirgi saqlash birinchi yozuvni bosib ketishi mumkin. Katta guruh uchun alohida participants/choices jadvallari va tranzaksion RPC tavsiya qilinadi.

Funksiyalar:
- Bosh sahifa va 16:9 rasm tanlash
- Kirish paroli
- 5 karta, aralashtirish
- 5 ishtirokchi rasmi/ismi/shaxsiy PIN
- Kartani tanlash, raqamni ochish, qizil bog‘lovchi chiziq
- Admin sozlamalari va realtime yangilanish
