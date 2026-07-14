# 🥩 고기시세 (Gogisise) DB & Backend

> 정육점 사장님들을 위한 **초간단 고기 시세 자동 조회 서비스**

![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat&logo=fastapi&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=flat&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)

## 🎯 프로젝트 목적 (Project Purpose)

**"복잡한 조건 선택 없이, 앱을 켜자마자 특대형 글씨로 오늘 시세를 확인하세요."**

우리 서비스는 복잡한 도매 사이트에서 매일같이 조건(축종, 성별, 등급, 부위 등)을 변경하며 작은 글씨로 시세를 확인해야 했던 **60대 안팎의 정육점 사장님들이 겪는 피로감을 해소**하기 위해 탄생했습니다.

딱 한 번의 초기 설정(관심 부위 즐겨찾기)만 거치면, 이후부터는 앱을 켜기만 해도 도매 시세 데이터를 기반으로 **어제 대비 가격 변동을 직관적이고 큰 글씨로** 즉시 제공합니다.

### ✨ 핵심 해결 과제 (Solution)
1. **제로 터치 (Zero-Touch) UX:** 수동 검색 과정 생략, 앱 실행 즉시 관심 부위 시세 자동 노출
2. **최고의 가시성:** 노안이 온 사용자도 안경 없이 쉽게 식별할 수 있는 대형 타이포그래피 설계
3. **직관적인 시세 비교:** 전일 대비 가격 상승/하락 등 가장 궁금해하는 핵심 변동폭을 한눈에 파악

---

## 🏗️ 시스템 구조 (Architecture)

본 레포지토리(`gogisise_DB`)는 서비스 구동을 위한 **데이터베이스 구축(PostgreSQL) 및 백엔드(FastAPI)** 구성을 중점으로 관리됩니다.
프로젝트의 전체 설계도 및 규격은 `docs/` 폴더 내에 체계적으로 분리되어 있습니다.

- **`docs/bible/`**: 프로젝트 요구사항 정의서(PRD) 및 기술 스택 (헌법)
- **`docs/data/`**: 데이터베이스 ERD 및 각종 데이터 흐름 명세 (규격서)
- **`docs/design/`**: UI/UX 컴포넌트 및 화면 페이지 설계 명세 (청사진)
- **`.agents/`**: AI 에이전트 작업 지침, 규칙, 메모리 등 형상 관리

## 🚀 빠른 시작 (Getting Started)

프로젝트는 Docker 컨테이너 환경에서 손쉽게 실행될 수 있도록 구성 중입니다. (예정)

```bash
# 향후 제공될 실행 명령어
git clone https://github.com/tami-bang/gogisise_DB.git
cd gogisise_DB
docker-compose up -d
```
