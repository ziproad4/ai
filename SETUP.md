# 큐샵 코드 보관함 설치 순서

## 1. Supabase 테이블 만들기 (한 번만)
1. Supabase 대시보드에서 프로젝트 `wemuwftyouaamurdoxve`를 열어요.
2. **SQL Editor** → New query를 열어요.
3. `supabase/migrations/20261208000000_snippets.sql` 내용을 통째로 붙여 넣고 **Run**을 눌러요.
   - 기존 테이블은 건드리지 않아요. 예전 AI 프로젝트 테이블을 지우려면 Table Editor에서 직접 지우세요.
   - CLI를 쓰려면: `supabase login` → `supabase link --project-ref wemuwftyouaamurdoxve` → `supabase db push`. 이 PC에는 아직 Supabase CLI가 설치되어 있지 않아요.

## 2. 로그인 계정 만들기
1. **Authentication → Users → Add user → Create new user**에서 Email에 `아이디@example.com` (예: `gi4859@example.com`)을, Password에 비밀번호를 넣어요. **Auto Confirm User**를 켜 두세요.
   - 로그인 화면에서는 아이디(`gi4859`)만 입력하면 `@example.com`이 자동으로 붙어요. 다른 도메인을 쓰려면 `index.html`의 `LOGIN_DOMAIN`을 바꾸세요.
   - 페이지가 공개되어 있으니 비밀번호는 10자 이상으로 정하세요.
2. **Authentication → Sign In / Providers**에서 **Allow new users to sign up**을 꺼요.
   보관함 페이지는 사이트에 공개되므로, 다른 사람이 가입하지 못하게 막아 두는 거예요.
   가입하더라도 RLS 정책 때문에 각자 자기 코드만 볼 수 있어요.

## 3. 큐샵에 넣기 — 코드 블록 사용
푸터 칸에 넣으면 사이트의 모든 페이지에 보관함이 붙어서 안 돼요. **보관함 전용 페이지의 코드 블록**에 넣으세요.
1. 큐샵에서 새 페이지를 만들어요. 예: `/codes`. 메뉴에는 넣지 말고 숨김 처리해요.
2. 그 페이지에 **코드 블록**을 추가해요.
3. `index.html` 내용을 통째로 붙여 넣어요. 첫 줄이 `<!doctype html>`이어야 화면 전체가 iframe으로 그려져요.
4. 저장한 뒤 페이지를 열고 2번에서 만든 계정으로 로그인해요.

괄호 짝은 큐샵 저장 검사 방식으로 미리 확인해 두었어요. 주석과 문자열 안까지 모두 맞아요.

## 참고
- `sb_publishable_…` 키는 공개용 키라서 코드에 들어가도 괜찮아요. 데이터는 로그인한 본인만 접근할 수 있게 RLS로 막혀 있어요.
- 데이터베이스 비밀번호나 `service_role` / `sb_secret_…` 키는 절대 코드에 넣지 마세요.
- 이 파일을 PC에서 바로 열어도 똑같이 동작해요.
