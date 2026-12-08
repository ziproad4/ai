-- 큐샵 코드 보관함: snippets 테이블
-- Supabase 대시보드 > SQL Editor 에 통째로 붙여 넣고 Run 하거나,
-- supabase link 후 supabase db push 로 적용합니다.
-- 기존 테이블은 건드리지 않습니다.

create table if not exists public.snippets (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  title       text not null check (char_length(title) between 1 and 200),
  topic       text not null default '미분류',
  slot        text not null default '푸터' check (slot in ('헤더', '바디', '푸터', '코드 블록', '기타')),
  verified    boolean not null default false,
  note        text not null default '',
  code        text not null default '',
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

create index if not exists snippets_user_updated_idx on public.snippets (user_id, updated_at desc);

-- 수정할 때마다 updated_at 갱신
create or replace function public.snippets_touch()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists snippets_touch on public.snippets;
create trigger snippets_touch
  before update on public.snippets
  for each row execute function public.snippets_touch();

-- 행 수준 보안: 로그인한 본인 코드만 읽고 쓰기
alter table public.snippets enable row level security;

drop policy if exists "snippets_select_own" on public.snippets;
drop policy if exists "snippets_insert_own" on public.snippets;
drop policy if exists "snippets_update_own" on public.snippets;
drop policy if exists "snippets_delete_own" on public.snippets;

create policy "snippets_select_own" on public.snippets
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "snippets_insert_own" on public.snippets
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "snippets_update_own" on public.snippets
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "snippets_delete_own" on public.snippets
  for delete to authenticated using ((select auth.uid()) = user_id);

-- 로그인하지 않은 방문자(anon)는 접근 불가
revoke all on public.snippets from anon;
grant select, insert, update, delete on public.snippets to authenticated;
