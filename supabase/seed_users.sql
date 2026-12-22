-- ============================================================
--  DATA AWAL AKUN DUMMY (untuk demo & pengujian)
--  Jalankan SETELAH schema.sql dan seed.sql
--  Login: email di bawah / password: dummy123
-- ============================================================

do $$
declare
  u record;
  v_id uuid;
  v_cabor uuid;
begin
  for u in
    select * from (values
      ('admin@puslatkot.id',   'Admin PuslatTrack',    'admin',   null,          null),
      ('pelatih@puslatkot.id', 'Pelatih Dummy',        'pelatih', 'PLT-001',     'TKD'),
      ('atlet1@puslatkot.id',  'Atlet Dummy Satu',     'atlet',   '25061574030', 'TKD'),
      ('atlet2@puslatkot.id',  'Atlet Dummy Dua',      'atlet',   '25061574031', 'ATL')
    ) as t(email, nama, role, identitas, kode)
  loop
    if u.kode is not null then
      select id into v_cabor from public.cabor where kode = u.kode;
    else
      v_cabor := null;
    end if;

    select id into v_id from auth.users where email = u.email;

    if v_id is null then
      insert into auth.users (
        instance_id, id, aud, role, email, encrypted_password,
        email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
        created_at, updated_at, confirmation_sent_at
      ) values (
        '00000000-0000-0000-0000-000000000000',
        gen_random_uuid(),
        'authenticated',
        'authenticated',
        u.email,
        crypt('dummy123', gen_salt('bf')),
        now(),
        '{"provider":"email","providers":["email"]}'::jsonb,
        jsonb_build_object(
          'nama', u.nama,
          'role', u.role,
          'identitas', coalesce(u.identitas, ''),
          'cabor_id', coalesce(v_cabor::text, ''),
          'telepon', ''
        ),
        now(), now(), now()
      )
      returning id into v_id;

      insert into auth.identities (
        id, user_id, identity_data, provider, provider_id,
        last_sign_in_at, created_at, updated_at
      ) values (
        gen_random_uuid(), v_id,
        jsonb_build_object(
          'sub', v_id::text,
          'email', u.email,
          'email_verified', true,
          'phone_verified', false
        ),
        'email', v_id::text,
        now(), now(), now()
      )
      on conflict do nothing;
    end if;

    insert into public.profiles (id, nama, role, identitas, cabor_id, telepon, updated_at)
    values (v_id, u.nama, u.role, u.identitas, v_cabor, '', now())
    on conflict (id) do update
      set role = excluded.role,
          nama = excluded.nama,
          identitas = excluded.identitas,
          cabor_id = excluded.cabor_id;
  end loop;
end $$;

-- Verifikasi
select u.email, p.nama, p.role, c.nama as cabor
from public.profiles p
join auth.users u on u.id = p.id
left join public.cabor c on c.id = p.cabor_id
where u.email like '%@puslatkot.id'
order by p.role, u.email;
