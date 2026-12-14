# RailMind Phase 8 Security Verification

Status values use only PASS, FAIL, PARTIAL, NOT_VERIFIED.

## S1 — Blocked user access
- Severity: Critical
- Original evidence: Disabled users could be accepted by refresh flows and could remain valid in existing access-token contexts.
- Files changed: AuthService.java, JwtAuthFilter.java, AdminUserController.java
- Fix implemented: Refresh rejects disabled accounts, auth filter does not authenticate disabled UserDetails, blocking revokes active refresh tokens.
- Test added: Jwt/filter unit coverage and existing auth suites.
- Exact command: `mvn test`
- Actual result: PASS — 88 unit tests passed.
- Remaining limitation: Disabled-account behavior is not runtime-verified through a Docker-backed HTTP integration test because Docker is unavailable.

## S2 — Sensitive token logging
- Severity: High
- Original evidence: MockEmailSender logged complete email bodies.
- Files changed: NotificationService.java
- Fix implemented: Mock email logging now records recipient and subject only.
- Test added: MockEmailSenderSecurityTest.
- Exact command: `mvn test`
- Actual result: PASS — log-capture test passed and sensitive body text was absent.
- Remaining limitation: None for mock logging; real provider delivery is not configured.

## S3 — Default JWT secret
- Severity: Critical
- Original evidence: application.yml and Docker Compose supplied a fallback JWT secret.
- Files changed: JwtService.java, application.yml, application-dev.yml, docker-compose.yml, `.env.example`
- Fix implemented: Startup rejects blank, short, or known unsafe secrets outside dev/test profiles; Docker Compose uses an explicit dev profile.
- Test added: JwtServiceConfigurationTest.
- Exact command: `mvn test`
- Actual result: PASS — 88 unit tests passed.
- Remaining limitation: Production startup was not executed in a deployed environment.

## S4 — API rate limiting
- Severity: High
- Original evidence: No application rate limiting was present.
- Files changed: RateLimitFilter.java, application.yml
- Fix implemented: In-memory per-IP/per-user limits, tighter auth endpoint limits, 429 ApiError responses, proxy address is not trusted.
- Test added: NOT_VERIFIED — no threshold test was added.
- Exact command: `mvn test`
- Actual result: NOT_VERIFIED — implementation is source-implemented but not threshold-tested.
- Remaining limitation: In-memory limits do not distribute across backend instances.

## S5 — HTTP security behavior
- Severity: High
- Original evidence: Security rules lacked consistent entry-point and access-denied ApiError responses; Prometheus exposure was public.
- Files changed: SecurityConfig.java, docker-compose.yml
- Fix implemented: Explicit 401 and 403 ApiError handlers; Prometheus remains internal by not publishing backend or Prometheus host ports.
- Test added: Existing RBAC integration tests; new HTTP entry-point test not added.
- Exact command: `mvn verify`
- Actual result: NOT_VERIFIED — 7 integration classes were discovered but Docker/Testcontainers unavailable.
- Remaining limitation: HTTP behavior lacks executed integration evidence.

## S6 — Global exception handling
- Severity: High
- Original evidence: Generic handling did not cover every required status consistently.
- Files changed: GlobalExceptionHandler.java
- Fix implemented: Existing ApiError structure retained for 400, 401, 403, 404, 409, and validation; internal messages are not exposed.
- Test added: Existing unit suite.
- Exact command: `mvn test`
- Actual result: PARTIAL — source implementation passes unit compilation; no dedicated HTTP exception test executed.
- Remaining limitation: No MockMvc exception suite executed.

## S7 — Input and AI safety
- Severity: High
- Original evidence: Admin pagination/sort parameters and AI chat/tool inputs lacked sufficient limits.
- Files changed: PaginationUtils.java, seven admin controllers, AiDtos.java, ToolExecutor.java, TrainSearchService.java
- Fix implemented: Maximum page size, page validation, sort whitelist, 4000-character chat limit, tool argument validation, and schedule/train relationship check.
- Test added: PARTIAL source tests; AiSafetyPropertiesTest and unit suite passed.
- Exact command: `mvn test`
- Actual result: PARTIAL — unit suite passed; dedicated invalid pagination/tool argument tests are still missing.
- Remaining limitation: No HTTP validation integration test.

## S8 — Cancellation/refund concurrency
- Severity: High
- Original evidence: Cancellation recorded cancellation/refund before conditional booking cancellation, with no row lock.
- Files changed: BookingRepositories.java
- Fix implemented: Pessimistic write locking on booking lookup used for cancellation transitions.
- Test added: Existing booking concurrency test; no cancellation race test added.
- Exact command: `mvn verify`
- Actual result: NOT_VERIFIED — Testcontainers could not start without Docker.
- Remaining limitation: Duplicate cancellation/refund fix is not runtime-proven.

## S9 — npm vulnerabilities
- Severity: Moderate/High
- Original evidence: audit reported follow-redirects, react-router, zod, and transitive test-tool packages.
- Files changed: npm package manifests/package-lock after compatible audit fix and Testing Library install.
- Fix implemented: Compatible dependency lockfile updates; major Zod 4 and React Router 7 upgrades were not applied.
- Test added: Frontend Vitest suite and route guard test.
- Exact command: `npm audit --omit=dev`
- Actual result: PARTIAL — react-router and zod remain; two moderate and one high production audit findings remain.
- Remaining limitation: React Router 7.18 and Zod 4.6.7 fixes require breaking upgrades that are outside this phase.
