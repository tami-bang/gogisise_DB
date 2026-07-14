-- 1. 확장 모듈 추가 (UUID 자동 생성을 위함)
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- =========================================================
-- 1. 원본 데이터 관리 (Raw Data)
-- =========================================================
CREATE TABLE "Raw_Records" (
    "rawRecordId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "sourceName" VARCHAR NOT NULL,
    "collectedAt" TIMESTAMP NOT NULL,
    "rawProductName" VARCHAR NOT NULL,
    "price" INT NOT NULL,
    "species" VARCHAR NOT NULL,
    "storageType" VARCHAR NOT NULL,
    "grade" VARCHAR,
    "ageInMonths" INT,
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW()
);

-- =========================================================
-- 2. 서비스 제공 데이터 (Served Data)
-- =========================================================
CREATE TABLE "Market_Items" (
    "itemId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "species" VARCHAR NOT NULL,
    "storageType" VARCHAR NOT NULL,
    "category" VARCHAR NOT NULL,
    "displayName" VARCHAR NOT NULL,
    "grade" VARCHAR,
    "searchKeywords" VARCHAR NOT NULL,
    "currency" VARCHAR NOT NULL DEFAULT 'KRW',
    "priceUnit" VARCHAR NOT NULL DEFAULT 'KRW_PER_KG',
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    "updatedAt" TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE "Market_Item_Prices" (
    "priceId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "itemId" UUID NOT NULL,
    "marketDate" DATE NOT NULL,
    "price" INT,
    "previousPrice" INT,
    "changeAmount" INT,
    "trendStatus" VARCHAR,
    "highestPrice" INT,
    "lowestPrice" INT,
    "participantCount" INT,
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT "fk_market_item_prices_item" FOREIGN KEY ("itemId") REFERENCES "Market_Items" ("itemId") ON DELETE CASCADE,
    CONSTRAINT "uk_market_item_prices_date" UNIQUE ("itemId", "marketDate")
);

-- =========================================================
-- 3. 회원 및 인증 관리 (Auth & Users)
-- =========================================================
CREATE TABLE "Users" (
    "userId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "email" VARCHAR NOT NULL UNIQUE,
    "phone" VARCHAR NOT NULL UNIQUE,
    "password" VARCHAR,
    "nickname" VARCHAR NOT NULL,
    "status" VARCHAR NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    "updatedAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    "deletedAt" TIMESTAMP
);

CREATE TABLE "User_Social_Accounts" (
    "socialId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "userId" UUID NOT NULL,
    "provider" VARCHAR NOT NULL,
    "providerUid" VARCHAR NOT NULL,
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT "fk_social_accounts_user" FOREIGN KEY ("userId") REFERENCES "Users" ("userId") ON DELETE CASCADE
);

CREATE TABLE "User_Tokens" (
    "tokenId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "userId" UUID NOT NULL,
    "refreshToken" VARCHAR NOT NULL,
    "isBlacklisted" BOOLEAN NOT NULL DEFAULT FALSE,
    "expiresAt" TIMESTAMP NOT NULL,
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT "fk_user_tokens_user" FOREIGN KEY ("userId") REFERENCES "Users" ("userId") ON DELETE CASCADE
);

-- [고급 요건 반영] TTL 처리를 위한 expiresAt 인덱스 생성 (만료 토큰 빠른 조회 및 배치 삭제 목적)
CREATE INDEX "idx_user_tokens_expires_at" ON "User_Tokens" ("expiresAt");

-- =========================================================
-- 4. 유저 활동 이력 (User Activities)
-- =========================================================
CREATE TABLE "Favorites" (
    "favoriteId" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    "userId" UUID NOT NULL,
    "itemId" UUID NOT NULL,
    "createdAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT "fk_favorites_user" FOREIGN KEY ("userId") REFERENCES "Users" ("userId") ON DELETE CASCADE,
    CONSTRAINT "fk_favorites_item" FOREIGN KEY ("itemId") REFERENCES "Market_Items" ("itemId") ON DELETE CASCADE,
    CONSTRAINT "uk_favorites_user_item" UNIQUE ("userId", "itemId")
);

-- [고급 요건 반영] 파티셔닝 구조를 갖는 로그 테이블
-- PostgreSQL 파티셔닝의 특성상 파티션 키(viewedAt)가 PK 또는 UNIQUE 키에 포함되어야 함
CREATE TABLE "User_Views_Log" (
    "logId" UUID DEFAULT gen_random_uuid(),
    "userId" UUID NOT NULL,
    "itemId" UUID NOT NULL,
    "viewedAt" TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY ("logId", "viewedAt"), 
    CONSTRAINT "fk_views_log_user" FOREIGN KEY ("userId") REFERENCES "Users" ("userId") ON DELETE CASCADE,
    CONSTRAINT "fk_views_log_item" FOREIGN KEY ("itemId") REFERENCES "Market_Items" ("itemId") ON DELETE CASCADE
) PARTITION BY RANGE ("viewedAt");

-- 파티셔닝 예시: 개발 및 초기 테스트를 위한 이번 달 파티션 생성
CREATE TABLE "User_Views_Log_2026_07" PARTITION OF "User_Views_Log" 
FOR VALUES FROM ('2026-07-01 00:00:00') TO ('2026-08-01 00:00:00');

CREATE TABLE "User_Views_Log_2026_08" PARTITION OF "User_Views_Log" 
FOR VALUES FROM ('2026-08-01 00:00:00') TO ('2026-09-01 00:00:00');
