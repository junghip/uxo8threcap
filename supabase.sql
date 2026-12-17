-- UXO 8기 연말결산 방명록 (Supabase → SQL Editor에 붙여넣고 Run)
create table if not exists public.guestbook (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(btrim(name)) between 1 and 16),
  msg  text not null check (char_length(btrim(msg)) between 1 and 200),
  created_at timestamptz not null default now()
);

alter table public.guestbook enable row level security;

-- 누구나 읽기
create policy "guestbook read" on public.guestbook
  for select to anon, authenticated using (true);

-- 누구나 쓰기 (수정·삭제는 불가: 지우는 건 Supabase 대시보드에서)
create policy "guestbook write" on public.guestbook
  for insert to anon, authenticated with check (true);

-- 글을 쓸 때 이름과 내용만 넣을 수 있게 (id·작성시간은 서버가 정함)
grant usage on schema public to anon, authenticated;
grant select on public.guestbook to anon, authenticated;
revoke insert on public.guestbook from anon, authenticated;
grant insert (name, msg) on public.guestbook to anon, authenticated;

-- 새 글이 다른 사람 화면에도 바로 뜨게
alter publication supabase_realtime add table public.guestbook;
