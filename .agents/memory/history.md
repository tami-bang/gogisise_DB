# 히스토리 (작업 완료 기록)

## 2026-07-13

### 🔐 사용자 인증 아키텍처 및 UI 구현 (User Authentication)
- **Zero Trust 및 클린 아키텍처 적용**
  - E2EE(End-to-End Encryption) 대응 모킹 암호화 모듈(`crypto.ts`) 개발.
  - UI 컴포넌트 내 직접적인 `fetch` 차단을 위해 `authService`, `authMock` 도입.
  - 보안 강화를 위해 `accessToken`을 `localStorage`가 아닌 메모리(`AuthContext`)에만 격리 보관.
- **Silent Refresh 및 부트스트랩 기능**
  - 앱 렌더링 전 백엔드 리프레시를 모방한 `useInitializeAuth` 도입으로 토큰 무실점 복구 체계 마련.
- **인증 폼 고도화 및 UX 맵핑**
  - 로그인, 회원가입, 비밀번호 찾기(매직링크), 이메일 찾기 등 인증 바텀시트 폼(`AuthBottomSheet` 및 하위 폼) 구현 완성.
  - 백엔드 에러 시스템 코드를 사용자 친화적인 한국어로 변환해주는 `errorDictionary` 연동.
  - 로그인 5회 실패 시 폼 잠금(Brute Force 방어 로직) 등 보안/UI 개선 완료.
- **유효성 검증(Validation)**
  - 이메일, 닉네임, 폰번호, 비밀번호 복합 규칙 검증 유틸(`validation.ts`) 구현 및 실시간 검증 적용.

### 🛠️ 프로젝트 구조 개편 및 TypeScript 도입 (Architecture & Setup)
- **TypeScript 환경 마이그레이션**
  - 기존 JavaScript 코드를 TypeScript(`*.tsx`, `*.ts`)로 변환 및 컴포넌트/API 모듈 계층 구조 개편 완료.
- **문서화 (Documentation)**
  - `README.md` 개편 및 데이터 관점 CRUD, API 매핑 기준 문서화(`INTERNAL_RAW_SPEC.md`, `USER_SERVED_SPEC.md`).
  - 에셋 확장자 정리 및 불필요 파일 삭제.

### ✨ 메인 화면 고도화 및 기능 구현 (Main Page Features)
- **메인 화면 카테고리 탭 및 스크롤 기능**
  - 카테고리 탭(`SegmentedControl`) 적용 및 무한 스크롤(페이지네이션 로딩) 기능 구현.
  - 즐겨찾기 시세 목록 화면 고도화, 상태 처리 및 레이아웃 텍스트 수정.

### 📊 시세 목록 및 상세 조회 구현 (Market List & Detail)
- **전체 시세 목록 및 상세 바텀시트**
  - 전체 시세 목록 페이지(`AllPricesPage.tsx`) 및 검색/필터링 기능 적용.
  - 모바일 친화적인 시세 상세 조회 바텀시트(`PriceDetailSheet.tsx`) 구현.
- **버그 수정 (Bug Fixes)**
  - 한글 초성 검색 인덱싱 매칭(`koreanSearch.ts`) 관련 버그 해결.
  - 모달 및 바텀시트의 `z-index` 겹침 문제 및 화면 레이아웃 최적화 완료.
  - 상태 불일치 버그 수정 (상단 카운트 및 시각적 목록 간 차이 해결).

### 🔐 사용자 인증 아키텍처 설계 (User Authentication Architecture)
- **인증 데이터 명세서 작성**
  - `docs/data/USER_AUTH_SPEC.md` 생성 및 사용자 인증/인가 관련 데이터 흐름 정의.
  - `USER_SERVED_SPEC.md`와 연계하여 서비스 제공 데이터와 인증 로직 정렬 설계.