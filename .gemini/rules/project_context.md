# PROJECT CONTEXT: Telemetry OS Mobile & Database Architecture

## 1. Executive Summary
**Telemetry OS** is a high-performance clinical bio-telemetry mobile application built in Flutter, inspired by Formula 1 telemetry dashboards and elite athletic performance monitoring.

---

## 2. PostgreSQL Database Schema (Railway Minimal 4-Table DDL)

```sql
-- Enable pgcrypto extension for UUID generation
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 1. USERS TABLE
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    full_name VARCHAR(100),
    timezone VARCHAR(50) DEFAULT 'UTC',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. METRIC_ENTRIES TABLE (Physiological inputs: sleep, energy, focus, stress)
CREATE TABLE IF NOT EXISTS metric_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    sleep_hours NUMERIC(4, 2), -- e.g. 7.50
    energy_score SMALLINT CHECK (energy_score BETWEEN 0 AND 100),
    focus_score SMALLINT CHECK (focus_score BETWEEN 0 AND 100),
    stress_load SMALLINT CHECK (stress_load BETWEEN 0 AND 100),
    heart_rate_bpm SMALLINT,
    timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 3. SESSIONS TABLE (Deep Work, Exercise, Pit Stop Recovery)
CREATE TABLE IF NOT EXISTS sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    session_type VARCHAR(50) NOT NULL, -- e.g. 'deep_work', 'workout', 'pit_stop'
    title VARCHAR(150) NOT NULL,
    duration_seconds INTEGER NOT NULL,
    result_status VARCHAR(50) NOT NULL DEFAULT 'completed', -- 'completed', 'aborted'
    focus_grip_percentage SMALLINT CHECK (focus_grip_percentage BETWEEN 0 AND 100),
    started_at TIMESTAMPTZ NOT NULL,
    ended_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 4. PERFORMANCE_SCORES TABLE (Calculated readiness scores & JSON breakdown)
CREATE TABLE IF NOT EXISTS performance_scores (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    calculated_score SMALLINT NOT NULL CHECK (calculated_score BETWEEN 0 AND 100),
    breakdown JSONB NOT NULL, -- e.g. {"energy": 92, "focus": 85, "recovery": 78, "stress": 42}
    score_date DATE NOT NULL,
    calculated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_user_score_date UNIQUE (user_id, score_date)
);

-- INDEXES
CREATE INDEX IF NOT EXISTS idx_metric_entries_user_timestamp ON metric_entries(user_id, timestamp DESC);
CREATE INDEX IF NOT EXISTS idx_sessions_user_started ON sessions(user_id, started_at DESC);
CREATE INDEX IF NOT EXISTS idx_performance_scores_user_date ON performance_scores(user_id, score_date DESC);
```

---

## 3. Flutter App Architecture & Screen Structure

### Theme & Motion System
- **Colors (`lib/theme/app_theme.dart`)**: Light + OLED Cyber Dark (`#0B1314` surface, `#98F1FA` neon teal).
- **Haptic & Scale Animation (`lib/widgets/silky_button.dart`)**: `SilkyButton` wrapper for `0.96` spring scale and `HapticFeedback.lightImpact()`.
- **Page Transitions (`lib/utils/silky_page_route.dart`)**: `SilkyPageRoute` for smooth `Slide + Fade` page routing.
- **Live Controller (`lib/controllers/telemetry_controller.dart`)**: Real-time bio-stream simulation with 1.5s periodic updates.
- **Theme Controller (`lib/controllers/theme_controller.dart`)**: Live hot-swapping between Light and OLED Dark mode.

### Implemented Screen Map
1. **Executive Dashboard (`lib/screens/dashboard_screen.dart`)**: Readiness score `87/100`, action buttons, Telemetría Base.
2. **Live Telemetry & Baseline Analysis (`lib/screens/telemetry_screen.dart`)**: Segmented view switcher, animated Bezier charts, Baseline Score `92`.
3. **Deep Work Active Session (`lib/screens/deep_work_session_screen.dart`)**: Radial timer `45:22`, live gauges, floating coral red end button.
4. **AI Race Engineer Assistant (`lib/screens/race_engineer_screen.dart`)**: Interactive AI chat, status capsule, action chips.
5. **Pit Stop Clinical Recovery Protocol (`lib/screens/pit_stop_screen.dart`)**: 192x192 pulsing `cta-pulse` start button, pre vs post yield cards.
6. **Personal Setup (`lib/screens/personal_setup_screen.dart`)**: Telemetry input switches & dynamic predicted output bar.
7. **Lap Times & Session History (`lib/screens/lap_times_screen.dart`)**: Historical lap list with date boxes, personal best row highlights, and `SessionDetailBottomSheet`.
8. **Telemetry Sessions (`lib/screens/sessions_screen.dart`)**: Category filter chips, interactive session bottom sheets.
9. **User Profile & Hardware Sensors (`lib/screens/profile_screen.dart`)**: Connected smart devices and telemetry preferences.

---

## 4. Coding & Architecture Directives for AI Agents
- Always maintain Material 3 ancestry and non-deprecated methods (`withValues(alpha: ...)`, `activeThumbColor`).
- Wrap interactive elements in `SilkyButton` or use `HapticFeedback` for tactile responsiveness.
- Use `SilkyPageRoute` when pushing new fullscreen routes.
- Ensure `flutter analyze` and `flutter test` remain at 0 errors.
