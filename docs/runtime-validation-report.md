# Runtime Validation Report

**Generated**: 2026-12-01  
**Target**: `C:\Users\piyus\Downloads\railmind-v14-phase7-complete (1)`

## Summary

| Step | Status | Exit Code | Details |
|---|---|---:|---|
| Local PostgreSQL readiness | PASS | 0 | Existing Windows PostgreSQL service running; `pg_isready -h localhost -p 5432` accepted connections. |
| Backend unit tests | PASS | 0 | `mvn test`; 88 tests, 0 failures, 0 errors, 0 skipped. |
| Backend integration tests | FAIL | 1 | `mvn verify`; Failsafe discovered 7 `*IT` classes but Testcontainers could not find a Docker daemon. |
| Frontend lint | PASS | 0 | `npm run lint`. |
| Frontend production build | PASS | 0 | `npm run build`. |
| Frontend unit/component tests | PASS | 0 | `npm test`; 5 tests passed. |
| Frontend TypeScript check | PASS | 0 | `npx tsc --noEmit`. |
| Local compose validation | PASS | 0 | `docker compose -f docker-compose.local.yml config`; only Redis and Kafka are configured. |
| Backend startup | NOT_VERIFIED | n/a | `Start-RailMindBackend.ps1` was invoked and stopped at its blank-DB-password guard; the Spring application was not launched. PostgreSQL 18 also lacks the pgvector extension files required by V8. |
| Redis/Kafka startup | NOT_VERIFIED | n/a | Startup script reached Docker but could not connect to `dockerDesktopLinuxEngine`; Docker Desktop daemon is stopped. |
| Browser E2E | NOT_VERIFIED | n/a | Fail-fast: backend startup prerequisites are not met; no browser test was run. |

**Overall**: PARTIAL

## Environment

- Docker: UNAVAILABLE — Docker CLI exists, but `docker info` failed because the Docker Desktop Linux engine named pipe is absent.
- Node.js: AVAILABLE — v22.13.0.
- Java/Maven: AVAILABLE — Java 22.0.1; Maven 3.9.15. Project compiles for Java 21.
- PostgreSQL: AVAILABLE — Windows service `postgresql-x64-18` running; port 5432 accepts connections.
- pgvector: UNAVAILABLE — no `vector.control` file in the PostgreSQL 18 extension directory.
- Redis/Kafka: UNAVAILABLE — no local services found/listening; Docker daemon unavailable.

## Local-run prerequisites

1. Enter local PostgreSQL username/password in the ignored root `.env`.
2. Install pgvector for the existing PostgreSQL 18 installation. Do not install a second PostgreSQL server.
3. Start Docker Desktop and run `.\scripts\Start-RailMindInfrastructure.ps1` for Redis and Kafka.
4. Run `.\scripts\Start-RailMindBackend.ps1`, then `.\scripts\Start-RailMindFrontend.ps1`.

The application selects `AI_PROVIDER=mock` by default, requiring no API key. The code also supports OpenAI and Anthropic; live use requires the corresponding provider variable and key in `.env`.
