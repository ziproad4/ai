-- 무료 요금제 프로젝트가 7일 동안 쓰이지 않으면 일시 정지되는 것을 막기 위한 확인용 함수.
-- GitHub Actions가 며칠마다 이 함수를 불러 데이터베이스를 한 번씩 깨웁니다.
-- 데이터는 읽지 않고 현재 시각만 돌려줍니다.

create or replace function public.keepalive()
returns timestamptz
language sql
stable
security invoker
set search_path = ''
as $$
  select now();
$$;

revoke all on function public.keepalive() from public;
grant execute on function public.keepalive() to anon, authenticated;
