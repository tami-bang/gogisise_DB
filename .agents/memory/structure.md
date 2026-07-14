# 프로젝트 디렉토리 구조 (Project Structure)

> 💡 본 문서의 목적은 현재 프로젝트의 최신 구조를 정의하고 동기화하는 것입니다. 에이전트가 `/structure` 명령을 통해 실시간 트리 구조를 기반으로 자동 갱신한 메모리입니다.

## 📁 전체 구조 트리 (주석포함)

```text
.
├── .agents                                # 에이전트 시스템 전체 메인 가이드라인 (Entry Point)
│   ├── memory                             # 상태 및 구조 메모리 보관
│   │   ├── context.md                     # 문맥
│   │   ├── history.md                     # 작업 완료 기록
│   │   ├── status.md                      # 현재 상태
│   │   └── structure.md                   # 디렉토리 구조
│   ├── rules                              # 에이전트 시스템 규칙
│   │   ├── education.md                   # 교육 가이드라인
│   │   └── rules.md                       # 전역 룰
│   └── workflows                          # 명령어/태스크별 에이전트 작동 워크플로우
│       ├── arichitecture.md               # 아키텍처 가이드라인
│       ├── commit_convention.md           # 커밋 컨벤션
│       ├── feature_request.md             # 기능 요청
│       └── structure.md                   # 구조 갱신 명령(/structure) 처리 워크플로우
├── docs                                   # 프로젝트 관련 기획 및 디자인 문서(설계도) 보관
│   ├── bible                              # 프로젝트 핵심 원칙 및 명세서(바이블)
│   │   ├── CATEGORIES.md                  # 카테고리 명세서
│   │   ├── FUNCTIONS.md                   # 기능 명세서
│   │   ├── PRD.md                         # 제품 요구사항 정의서
│   │   ├── TECHSTACK.md                   # 기술 스택 명세
│   │   └── commit_convention.md           # 깃 커밋 메시지 규칙 가이드
│   ├── data                               # 데이터 모델 및 명세
│   │   ├── ERD.html                       # 데이터베이스 ERD HTML 시각화
│   │   ├── ERD_SPEC.md                    # 데이터베이스 ERD 명세
│   │   ├── INTERNAL_RAW_SPEC.md           # 내부 로우 데이터 구조
│   │   ├── USER_AUTH_SPEC.md              # 사용자 인증/권한 명세
│   │   └── USER_SERVED_SPEC.md            # 사용자 제공 데이터 명세
│   └── design                             # 화면 설계 및 컴포넌트 디자인 시스템
│       ├── BASE.md                        # 기본 디자인 시스템
│       ├── components                     # 재사용 가능한 UI 컴포넌트 명세
│       │   ├── 1_button.md                # 버튼 컴포넌트 명세
│       │   ├── 2_card.md                  # 카드 컴포넌트 명세
│       │   ├── 3_badge.md                 # 뱃지 명세
│       │   ├── 4_chart.md                 # 차트 명세
│       │   ├── 5_header_footer.md         # 헤더 푸터 명세
│       │   ├── 6_toggle_tab.md            # 토글 및 탭 명세
│       │   └── 7_grid_tile.md             # 그리드 타일 명세
│       └── pages                          # 개별 화면 명세
│           ├── 0_main(mobile).md          # 모바일 메인
│           ├── 0_main(window).md          # 윈도우 메인
│           ├── 1_detail_price.md          # 가격 상세 조회
│           ├── 2_onboarding_step1_textsize.md # 텍스트 설정 온보딩
│           ├── 3_onboarding_step2_selectcategory.md # 관심 카테고리 온보딩
│           └── 4_onboarding_step3_searchableselect.md # 검색 온보딩
└── init.sql                               # PostgreSQL 초기화 스크립트 (테이블 생성 및 시드 데이터)
```

## 🧠 주요 폴더 및 파일 설명 (비유: 회사 조직 및 설계도)

이 프로젝트를 하나의 **'IT 회사 조직'과 그 '설계도'**에 비유하여 설명합니다.

1. **`.agents/` (경영 지원 AI 로봇 - 영속적 기억 장치)**
   - 프로젝트의 흐름과 규칙을 관리하는 두뇌입니다.
   - `memory/`를 통해 현재 상태와 프로젝트 개요를 잊지 않고 기억하며, `rules/`와 `workflows/`를 통해 정해진 지침에 따라 업무를 완벽하게 보조합니다.

2. **`docs/` (기획/디자인 부서 & 회사 설계도)**
   - 회사의 나아갈 방향과 규칙, 화면의 청사진을 보관하는 곳입니다.
   - **`bible/`**: 회사의 핵심 가치와 요구사항, 기술 스택을 명시하는 '헌법' 역할을 합니다.
   - **`design/`**: 디자이너와 기획자가 구상한 UI/UX 설계도면(컴포넌트 및 페이지 명세)들이 모여있습니다.
   - **`data/`**: 시스템 내 데이터 모델 및 규격을 정의하는 곳으로, 인증 절차(`USER_AUTH_SPEC.md`) 및 데이터베이스 구조(`ERD_SPEC.md`, `ERD.html`)를 체계화합니다.

3. **`init.sql` (공장 부지 기초 공사 - 데이터베이스 설계도 구현)**
   - 설계도(ERD)를 바탕으로, 실제 데이터를 저장할 창고(PostgreSQL 데이터베이스)의 뼈대를 세우고 기초 물자를 채워 넣는(시드 데이터) 역할을 하는 스크립트입니다.