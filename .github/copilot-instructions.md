# Copilot Instructions — Starter template

**Purpose:** concise, actionable guidance to help AI coding agents be immediately productive in this repository.

> NOTE: I scanned the repo and found no code or project files. This is a starter template — please fill the placeholders (marked `<<...>>`) or point me to key files and I will update this with concrete examples from the codebase.

---

## 1) Big picture & architecture 💡
- High-level description: <<Short description of the system — services, clients, and responsibilities>>
- Language(s): <<e.g. TypeScript (Node), Python, Go, etc.>>
- Runtime & packaging: <<e.g. Docker, serverless, binary releases>>
- Entrypoints: <<e.g. `cmd/server/main.go`, `src/index.ts`, `app.py`>>
- Important boundaries: identify which folders map to services (e.g., `api/`, `worker/`, `ui/`) and any strict service contracts.

## 2) Local dev, build & run 🔧
- Typical local start command(s):
  - Backend: `<<e.g. make dev | npm run dev | ./scripts/start-backend>>`
  - Frontend: `<<e.g. npm start>>`
  - Containers: `docker-compose up -d` (if present)
- Not obvious steps to boot the app (DB migrations, seeds, environment variables):
  - `<<e.g. export DATABASE_URL=... && make migrate>>`
- Debug tips: how to attach a debugger or run with verbose logging: `<<example>>`

## 3) Tests & CI ✅
- Primary test command: `<<e.g. npm test | pytest -q | go test ./...>>`
- Focused tests locally (unit vs integration): e.g. `pytest tests/unit` or `npm test -- -t '<name>'`
- CI notes: name of workflow files (e.g., `.github/workflows/ci.yml`) and important checks (lint, security scan, build matrix).

## 4) Project-specific conventions & patterns 📐
- Directory layout conventions: e.g., `pkg/` vs `internal/`, or feature-sliced folders: `features/<name>/`.
- Error handling style: `<<e.g. return errors.Wrap >>` or exceptions with typed errors.
- Logging: `<<e.g. structured JSON via logger at debug/info/warn>>`
- Config pattern: `<<e.g. environment variables; files in /config >>`
- Testing patterns: how to mock dependencies, whether to use integration test databases, any recorded fixtures.

## 5) Integrations & external dependencies 🔗
- External services to be aware of (databases, queues, APIs): `<<e.g. Postgres, Redis, S3, Stripe>>`
- Auth/Secrets: where secrets are loaded (env, vault, GitHub secrets) and any guardrails (never commit secrets).
- API contracts: where OpenAPI / protobuf schemas live (if any).

## 6) When modifying code — rules for agents ⚠️
- Always run the full test suite and linters locally before proposing changes.
- Add or update tests for bug fixes and feature work.
- Preserve public API contracts; any breaking change must be documented in the PR description and CHANGELOG.
- Follow existing naming and folder conventions (see section 4); prefer local patterns over global style rules unless repo uses a formatter config (e.g., `.prettierrc`, `pyproject.toml`).

## 7) PR guidance & examples 📝
- PR title pattern: `type(scope): short description` (e.g., `fix(auth): handle null user`) — match the repo's convention.
- PR description checklist:
  - Summary of change
  - Testing performed (commands & results)
  - Rollout notes / migration steps (if any)
  - Related issue/PR

> Example PR body:
>
> **Summary**: Fix null pointer when user has no email.
>
> **How I tested**: `pytest tests/unit/test_user.py::test_null_email`
>
> **Notes**: No DB migration required.

## 8) Files/locations an AI should check before making changes 🔍
- `<<list of common files to check: Dockerfile, package.json, pyproject.toml, Makefile, .github/workflows/*, README.md, /src or /cmd>>`
- Tests directory: `<<tests/ | spec/ | __tests__>>`
- Lint & format config: `<<.eslintrc, .prettierrc, .github/workflows/ci.yml>>`

## 9) Quick troubleshooting checklist 🛠
- Build fails: check lockfiles and pinned versions (e.g., `package-lock.json`, `poetry.lock`)
- Tests flaky: look for environment-dependent tests or network calls; prefer to add recorded fixtures / mocks

## 10) What I could not discover automatically
- Concrete start/build/test commands (please paste here)
- Architecture diagram or a single-sentence mission statement
- Known brittle areas or technical debt hotspots

---

If you like, I can:
- Replace placeholders with concrete commands and examples if you point me to the main service files, top-level scripts, or CI workflow files.
- Merge this into an existing `.github/copilot-instructions.md` if you provide that content.

Please tell me any missing pieces (e.g., main language, how to run tests, important file paths) and I'll update this file with repository-specific examples.
