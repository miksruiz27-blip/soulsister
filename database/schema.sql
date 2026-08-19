-- ===================================================
-- TELEMETRY OS - Minimal PostgreSQL Database Schema
-- Optimized for Railway PostgreSQL Deployment
-- ===================================================

-- Enable pgcrypto extension for UUID generation if needed
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ---------------------------------------------------
-- 1. USERS TABLE
-- Stores user accounts, authentication & preferences
-- ---------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    full_name VARCHAR(100),
    timezone VARCHAR(50) DEFAULT 'UTC',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------
-- 2. METRIC_ENTRIES TABLE
-- Stores physiological telemetry inputs (sleep, energy, focus, stress)
-- ---------------------------------------------------
CREATE TABLE IF NOT EXISTS metric_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    sleep_hours NUMERIC(4, 2), -- e.g. 7.50 hours
    energy_score SMALLINT CHECK (energy_score BETWEEN 0 AND 100),
    focus_score SMALLINT CHECK (focus_score BETWEEN 0 AND 100),
    stress_load SMALLINT CHECK (stress_load BETWEEN 0 AND 100),
    heart_rate_bpm SMALLINT,
    timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------
-- 3. SESSIONS TABLE
-- Stores deep work, exercise, and pit stop recovery sessions
-- ---------------------------------------------------
CREATE TABLE IF NOT EXISTS sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    session_type VARCHAR(50) NOT NULL, -- e.g. 'deep_work', 'workout', 'pit_stop'
    title VARCHAR(150) NOT NULL,
    duration_seconds INTEGER NOT NULL, -- duration in seconds
    result_status VARCHAR(50) NOT NULL DEFAULT 'completed', -- 'completed', 'aborted'
    focus_grip_percentage SMALLINT CHECK (focus_grip_percentage BETWEEN 0 AND 100),
    started_at TIMESTAMPTZ NOT NULL,
    ended_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------
-- 4. PERFORMANCE_SCORES TABLE
-- Stores calculated readiness scores (0-100) & JSON breakdown
-- ---------------------------------------------------
CREATE TABLE IF NOT EXISTS performance_scores (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    calculated_score SMALLINT NOT NULL CHECK (calculated_score BETWEEN 0 AND 100),
    breakdown JSONB NOT NULL, -- e.g. {"energy": 92, "focus": 85, "recovery": 78, "stress": 42}
    score_date DATE NOT NULL,
    calculated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_user_score_date UNIQUE (user_id, score_date)
);

-- ---------------------------------------------------
-- INDEXES FOR PERFORMANCE OPTIMIZATION
-- ---------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_metric_entries_user_timestamp 
    ON metric_entries(user_id, timestamp DESC);

CREATE INDEX IF NOT EXISTS idx_sessions_user_started 
    ON sessions(user_id, started_at DESC);

CREATE INDEX IF NOT EXISTS idx_performance_scores_user_date 
    ON performance_scores(user_id, score_date DESC);
