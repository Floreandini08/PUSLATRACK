-- ============================================================
--  Jadikan satu pengguna menjadi ADMIN
--  Jalankan di Supabase Dashboard > SQL Editor
--  Ganti email di bawah dengan email akun yang sudah Anda daftar
-- ============================================================

update public.profiles
set role = 'admin'
where id = (select id from auth.users where email = 'admin@example.com');

-- Cek hasilnya
select u.email, p.nama, p.role
from public.profiles p
join auth.users u on u.id = p.id
order by p.role;
