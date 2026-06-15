# AI-powered app review classifier project
_Exported on 15/06/2026 at 13:00:30 GMT+5 from Cursor (3.7.36)_

---

**User**

# AI-Powered App Review Classifier - Flutter Development Prompt

You are a Senior Flutter Architect and AI Engineer.

Build a production-ready Flutter application that analyzes mobile app store reviews and generates actionable product insights using the OpenAI API.

## Project Goal

The application should help a product team quickly understand customer feedback by automatically categorizing and summarizing app reviews.

The system receives approximately 50-100 raw app store reviews and must generate:

1. High Priority Issues
2. Regular Priority Issues
3. Feature Requests
4. Positive Reviews
5. AI Generated Product Insights

---

## Technical Stack

Frontend:

* Flutter
* Material 3
* GoRouter
* Riverpod
* Freezed
* Json Serializable

Backend:

* No custom backend initially
* OpenAI API directly from service layer

Local Storage:

* Hive or Isar

Charts:

* fl_chart

Dependency Injection:

* Riverpod

---

## Application Flow

User uploads or pastes reviews.

↓

OpenAI analyzes each review.

↓

AI returns:

* Category
* Severity
* Sentiment
* Theme

↓

Flutter groups similar reviews.

↓

Dashboard displays insights.

---

## Review Classification Categories

### High Priority Issues

Critical user-impacting problems:

Examples:

* App crashes
* Login failures
* Payment failures
* Data loss
* App not opening

### Regular Priority Issues

Examples:

* Slow loading
* Minor bugs
* UI glitches
* Performance issues

### Feature Requests

Examples:

* Dark mode
* Apple Watch support
* Export functionality
* Offline mode

### Positive Reviews

Examples:

* Great UX
* Easy onboarding
* Fast support
* Useful features

---

## AI Response Schema

For each review, OpenAI should return:

{
"category": "High Priority Issue",
"sentiment": "Negative",
"severity": 9,
"theme": "Camera Crash",
"summary": "Camera crashes while uploading photos"
}

Severity Scale:

1-3 = Low

4-6 = Medium

7-10 = High

---

## Screens

### 1. Dashboard Screen

Display:

* Total Reviews
* High Priority Count
* Regular Priority Count
* Feature Requests Count
* Positive Reviews Count

Charts:

* Category Distribution
* Sentiment Distribution

Top Issues Section

Top Requested Features Section

---

### 2. Import Reviews Screen

Options:

* Paste Reviews
* Upload CSV
* Upload JSON

Analyze Button

---

### 3. Analysis Progress Screen

Show:

* Processing Reviews
* Calling AI
* Generating Insights

Progress Indicator

---

### 4. Reviews Screen

Tabs:

* All
* High Priority
* Regular
* Feature Requests
* Positive

Review Card Fields:

* Original Review
* Theme
* Severity
* Category
* Sentiment

---

### 5. High Priority Issues Screen

Group reviews by theme.

Example:

Camera Crash (7 mentions)

Login Failure (4 mentions)

Payment Failure (3 mentions)

Sort by severity and occurrence count.

---

### 6. Feature Requests Screen

Group similar requests.

Example:

Dark Mode (12 requests)

Offline Mode (7 requests)

Apple Watch Support (3 requests)

---

### 7. Positive Feedback Screen

Group positive themes.

Example:

Easy To Use

Great Design

Excellent Support

---

### 8. AI Insights Screen

Generate executive summary.

Example:

Top Critical Issue:
Camera crashes affect 14% of users.

Recommendation:
Fix before next release.

Top Requested Feature:
Dark Mode

Overall Sentiment:
72% Positive

---

### 9. Export Screen

Generate:

* PDF Report
* CSV Export
* JSON Export

---

## Flutter Folder Structure

lib/

core/
├── constants
├── theme
├── network
├── utils

features/
├── dashboard
├── import_reviews
├── analysis
├── reviews
├── insights
├── export

models/
services/
repositories/

main.dart

---

## OpenAI Integration

Create OpenAIService.

Functions:

* classifyReview()
* analyzeBatchReviews()
* generateInsights()

Use structured JSON responses.

Use GPT model with JSON mode enabled.

---

## Expected Deliverables

1. Complete Flutter Architecture
2. Riverpod State Management
3. OpenAI Service Layer
4. Review Classification Engine
5. Dashboard Analytics
6. Theme Clustering Logic
7. AI Insights Generation
8. Export Functionality
9. Clean and Scalable Codebase

Follow Clean Architecture principles and production-grade Flutter development standards.


Before writing code, I would actually do one more prompt first:
Prompt #1: Generate complete Product Requirements Document (PRD) from this specification.
Prompt #2: Generate UX flow and wireframes for all screens.
Prompt #3: Generate Flutter architecture and folder structure.
Prompt #4: Start implementing screen-by-screen.

---

**Cursor**

Starting with Prompt #1: generating a complete PRD from your specification. Delegating that to a background worker.


Starting **Prompt #1** per your phased plan: a full **Product Requirements Document (PRD)** from your spec — no code, wireframes, or architecture yet.

The PRD will be written to `docs/PRD.md` and will cover executive summary, personas, KPIs, scope, user stories with acceptance criteria, functional/non-functional requirements, data and AI schemas, OpenAI integration, classification logic, exports, storage, risks, phased roadmap (aligned with Prompts #2–#4), and open questions.

When it’s ready, we can move to **Prompt #2** (UX flow and wireframes). Say if you want any sections emphasized (e.g. OpenAI cost controls or API key handling).

---

**User**

<system_notification>
The following task has finished. If you were already aware, ignore this notification and do not restate prior responses.

<task>
kind: subagent
status: success
task_id: 65ad6bd0-c217-41df-b929-724b566c57c4
title: Generate PRD document
detail: <user_visible_high_level_summary>
Created a production-grade PRD at docs/PRD.md for the greenfield Review Classifier Flutter app. It covers all 18 required sections (executive summary through open questions), documents that the repo is template-only, and aligns release phases with Prompts #2–#4. No blockers—the docs/ folder was created successfully.
</user_visible_high_level_summary>
<response>
## Deliverable

**File:** `/Users/apple/Office Work/Flutter Training/review_classifier/docs/PRD.md`

**Project baseline:** Greenfield Flutter template only (`lib/main.dart` counter demo, default `pubspec.yaml`, no `docs/` before this work). The PRD records that explicitly in the baseline section.

**Summary:** The PRD defines **Review Classifier** v1—a mobile Flutter app that imports 50–100 app store reviews (paste/CSV/JSON), classifies them via direct OpenAI calls (no backend), and surfaces five outputs: high/regular priority issues, feature requests, positive feedback, and AI product insights. It includes full user stories with acceptance criteria for all nine screens, numbered functional/non-functional requirements, data models and JSON contracts, OpenAI batching/rate-limit/cost rules, classification and grouping logic, dashboard/chart specs, export field definitions (PDF/CSV/JSON), local storage requirements, tech stack constraints, risks/assumptions, a roadmap aligned to Prompts #2–4, and 12 open questions for wireframes/architecture.

**Blockers:** None. `docs/` was created and `PRD.md` was written successfully.
</response>
output_path: /Users/apple/.cursor/projects/Users-apple-Office-Work-Flutter-Training-review-classifier/agent-transcripts/8f7e9425-f174-412f-8363-8b7e6bea449f/subagents/65ad6bd0-c217-41df-b929-724b566c57c4.jsonl
</task>
</system_notification>
<user_query>The beginning of the above subagent result is already visible to the user. Perform any follow-up actions (if needed). DO NOT regurgitate or reiterate its result unless asked. If multiple subagents have now completed and none are still running, briefly summarize the findings and conclusions across all of them. Otherwise, if no follow-ups remain, end your response with a brief third-person confirmation that the subagent has completed. Don't repeat the same confirmation every time.</user_query>

---

**Cursor**

Verifying the deliverable exists, then confirming completion.


The PRD is in place at `docs/PRD.md`. No further follow-up is required for Prompt #1.

When you want to continue the phased plan, Prompt #2 is UX flow and wireframes for all nine screens.

---

**User**

Start and use sub agents for working asychc and without error or issue

---

**Cursor**

Continuing with Prompt #2: UX flows and wireframes for all nine screens. Delegating to a background worker.


**Prompt #2** is running in the background: UX flows and wireframes for all nine screens, aligned with `docs/PRD.md`.

The deliverable will be `docs/UX_FLOW_AND_WIREFRAMES.md`. You’ll get a notification when it’s done; then we can run **Prompt #3** (architecture and folder structure) the same way.

---

**User**

Start prompt 3 in sub agent

---

**Cursor**

**Prompt #3** is running in the background: Flutter architecture and folder structure, based on `docs/PRD.md` and `docs/UX_FLOW_AND_WIREFRAMES.md`.

Expected outputs: `docs/ARCHITECTURE.md` and `docs/FOLDER_STRUCTURE.md`. You’ll be notified when it finishes.

---

**User**

now Start Implmentation

---

**Cursor**

Starting Prompt #4: full Flutter implementation. Delegating to a background worker with the PRD and existing docs as context.


**Prompt #4 (implementation)** is running in the background: dependencies, models, OpenAI service, Hive persistence, all nine feature areas, GoRouter, and `flutter analyze`.

You’ll get a notification when it finishes, including how to run the app with your OpenAI API key.

---

**User**

For open Ai we have to env file  i will place model and key there and used them

---

**Cursor**

Updating the app to load the OpenAI API key and model from a `.env` file. Delegating that change to a background worker.


The app is being wired to read **`OPENAI_API_KEY`** and **`OPENAI_MODEL`** from a root `.env` file (via `flutter_dotenv`). You’ll get a notification when it’s done.

**Your setup:** copy `.env.example` → `.env`, add your key and model, then run the app as usual. `.env` stays out of git.

---

**User**

<system_notification>
The following task has finished. If you were already aware, ignore this notification and do not restate prior responses.

<task>
kind: subagent
status: success
task_id: 76d13eae-8367-48bd-ac5e-9acab7bb9e63
title: Implement Flutter app
detail: <user_visible_high_level_summary>
Implemented the Review Classifier v1 Flutter app per PRD: Material 3 shell with 5-tab navigation, import (paste/CSV/JSON), OpenAI batch analysis with progress, Hive session persistence, dashboard charts, tabbed reviews, grouped issue screens, AI insights, and PDF/CSV/JSON export via share. Run with `flutter run --dart-define=OPENAI_API_KEY=sk-...`. `flutter analyze` is clean; `build_runner` and tests pass.
</user_visible_high_level_summary>
<response>
## Prompt #4 complete — Review Classifier v1

Greenfield template replaced with a working app aligned to `docs/PRD.md`, `docs/ARCHITECTURE.md`, and `docs/UX_FLOW_AND_WIREFRAMES.md`.

### Files created / modified (high level)

| Area | Paths |
|------|--------|
| **Config** | `pubspec.yaml`, `test/widget_test.dart` |
| **Entry** | `lib/main.dart`, `lib/app.dart` |
| **Models** | `lib/models/*` (+ generated `*.freezed.dart`, `*.g.dart`) |
| **Core** | `lib/core/constants/`, `theme/`, `router/`, `network/`, `utils/`, `providers/`, `widgets/` |
| **Services** | `lib/services/openai_service.dart`, `export_service.dart` |
| **Repositories** | `lib/repositories/session_repository.dart` |
| **Features** | `dashboard`, `import_reviews`, `analysis`, `reviews`, `high_priority`, `feature_requests`, `positive_feedback`, `insights`, `export`, `shell` |

### Commands run & results

```bash
flutter pub get # OK
dart run build_runner build --delete-conflicting-outputs # OK (18 outputs)
flutter analyze # No issues found
flutter test # All tests passed
```

### How to run with API key

```bash
cd "/Users/apple/Office Work/Flutter Training/review_classifier"
flutter run --dart-define=OPENAI_API_KEY=sk-your-key-here
```

API key is read via `String.fromEnvironment('OPENAI_API_KEY')` (`lib/core/network/openai_config.dart`). Without it, Import shows a clear setup message and Analyze is blocked.

### End-to-end flow

1. **Import** — paste (line/`---`/`|||`), CSV (`review_text`), or JSON 
2. **Analyze** — progress screen (Processing → Calling AI → Generating Insights) 
3. **Persist** — Hive box `analysis_sessions` 
4. **Explore** — Dashboard (stats + `fl_chart`), Reviews tabs, grouped issue screens, Insights 
5. **Export** — PDF / CSV / JSON via `share_plus`

### Architecture delivered

- **Stack:** Flutter Material 3, `go_router`, `flutter_riverpod`, Freezed + `json_serializable`, Hive, `fl_chart`, `http`, `file_picker`, `path_provider`, `share_plus`, `pdf`
- **Layers:** presentation → Riverpod → repositories → `OpenAIService`
- **OpenAI:** `classifyReview`, `analyzeBatchReviews` (batch size 5, retries/backoff on 429), `generateInsights` (JSON mode)

### Known limitations / follow-ups

- **API key:** compile-time `--dart-define` only (no Settings / `flutter_secure_storage` yet) 
- **Batching:** sequential per-review calls (not multi-review single request) 
- **No heuristic fallback** — missing key shows error UI only 
- **Session picker / resume job** — single active session; no multi-session UI 
- **Settings screen** — not implemented (PRD optional) 
- **Top issues drill-down** — regular-priority themes link to High Priority route 
- **Platform:** mobile-oriented; desktop/web not tuned 
- **Tests:** minimal smoke test with provider override 

`flutter analyze` passes; all nine feature areas are wired with real UI (no placeholder screens).
</response>
output_path: /Users/apple/.cursor/projects/Users-apple-Office-Work-Flutter-Training-review-classifier/agent-transcripts/8f7e9425-f174-412f-8363-8b7e6bea449f/subagents/76d13eae-8367-48bd-ac5e-9acab7bb9e63.jsonl
</task>
</system_notification>
<user_query>The beginning of the above subagent result is already visible to the user. Perform any follow-up actions (if needed). DO NOT regurgitate or reiterate its result unless asked. If multiple subagents have now completed and none are still running, briefly summarize the findings and conclusions across all of them. Otherwise, if no follow-ups remain, end your response with a brief third-person confirmation that the subagent has completed. Don't repeat the same confirmation every time.</user_query>

---

**Cursor**

Checking whether the `.env` integration finished and reconciling it with the implementation.


Implementation is complete; `.env` support from your earlier request isn’t in the repo yet. Starting that integration now.


**Across completed work:** Prompt #4 delivered a full v1 app (import → OpenAI analysis → Hive → dashboard, reviews, grouped screens, insights, export); `flutter analyze` and tests pass.

**Gap:** Your `.env` request wasn’t applied yet—the app still expects `--dart-define` for the API key.

**Follow-up in progress:** wiring `OPENAI_API_KEY` and `OPENAI_MODEL` from a root `.env` file (with `.env.example` and `.gitignore`). You’ll get a notification when that’s done.

---

**User**

<system_notification>
The following task has finished. If you were already aware, ignore this notification and do not restate prior responses.

<task>
kind: subagent
status: success
task_id: 0bcf2d37-faac-4651-9a05-b5263f1021bf
title: OpenAI .env configuration
detail: <user_visible_high_level_summary>
OpenAI is now configured via a root `.env` file using `flutter_dotenv`. Copy `.env.example` to `.env`, set `OPENAI_API_KEY` and optionally `OPENAI_MODEL`, then run `flutter run`. The API key is read from dotenv first (dart-define still works as a fallback). `.env` is gitignored and listed as a Flutter asset, so it must exist before build.
</user_visible_high_level_summary>
<response>
## Summary for parent

### Files changed
| File | Change |
|------|--------|
| `pubspec.yaml` | Added `flutter_dotenv: ^5.2.1`, asset `.env` |
| `.gitignore` | Added `.env` |
| `.env.example` | New template (not committed as secrets) |
| `lib/main.dart` | Loads dotenv before `runApp`, debug message if missing |
| `lib/core/constants/app_constants.dart` | Added `modelEnv`; removed dart-define comment |
| `lib/core/network/openai_config.dart` | Reads from dotenv; updated `missingKeyMessage`; dart-define fallback for API key |
| `lib/core/providers/app_providers.dart` | Passes model from `readModelFromEnvironment()` |
| `lib/services/openai_service.dart` | 401 message references `.env` |

### Environment variables
- `OPENAI_API_KEY` — required for analysis
- `OPENAI_MODEL` — optional; defaults to `gpt-4o-mini` if empty

### User setup
1. `cp .env.example .env` in project root 
2. Set `OPENAI_API_KEY` (and optionally `OPENAI_MODEL`) in `.env` 
3. `flutter pub get` 
4. `flutter run` 

`.env` must exist before build/run (it is a Flutter asset). It is gitignored — never commit real keys.

### Behavior
- **Primary:** values from `.env` via `flutter_dotenv`
- **Fallback:** `--dart-define=OPENAI_API_KEY=...` if dotenv key is empty
- **Model:** `OPENAI_MODEL` from dotenv, else `gpt-4o-mini`

### Verification
- `flutter pub get` — OK 
- `flutter analyze` — no issues 

A local `.env` was created from the example only so the asset path resolves for analyze; it is gitignored and not committed.
</response>
output_path: /Users/apple/.cursor/projects/Users-apple-Office-Work-Flutter-Training-review-classifier/agent-transcripts/8f7e9425-f174-412f-8363-8b7e6bea449f/subagents/0bcf2d37-faac-4651-9a05-b5263f1021bf.jsonl
</task>
</system_notification>
<user_query>The beginning of the above subagent result is already visible to the user. Perform any follow-up actions (if needed). DO NOT regurgitate or reiterate its result unless asked. If multiple subagents have now completed and none are still running, briefly summarize the findings and conclusions across all of them. Otherwise, if no follow-ups remain, end your response with a brief third-person confirmation that the subagent has completed. Don't repeat the same confirmation every time.</user_query>

---

**Cursor**

**Summary:** The app is implemented end-to-end (v1), and OpenAI config now reads from `.env` (`OPENAI_API_KEY`, optional `OPENAI_MODEL`), with `--dart-define` as a fallback for the key.

**Your action:** Put your real key and model in `.env` (from `.env.example` if needed), then `flutter run`.

The `.env` configuration subagent has finished; no further follow-up is required on that task.

---

**User**

<system_notification>
The following task has finished. If you were already aware, ignore this notification and do not restate prior responses.

<task>
kind: subagent
status: success
task_id: d3cba733-d77e-4e99-bec4-71e64d567e7c
title: Wire OpenAI .env file
detail: <user_visible_high_level_summary>
OpenAI `.env` integration is complete: `flutter_dotenv` loads `.env` at startup (missing file falls back to empty env), `OpenAiConfig` reads key/model from dotenv then dart-define/default, and setup errors point users through `.env.example` → `.env` and pubspec assets. `flutter analyze` passes with no issues.
</user_visible_high_level_summary>
<response>
## Files changed

| File | Change |
|------|--------|
| `pubspec.yaml` | Already had `flutter_dotenv: ^5.2.1` and `assets: - .env` |
| `.gitignore` | Already had `.env` |
| `.env.example` | Trimmed to required `OPENAI_API_KEY` / `OPENAI_MODEL` lines |
| `lib/main.dart` | `on FileNotFoundError` → `dotenv.testLoad()` (empty env, still initialized) |
| `lib/core/network/openai_config.dart` | Safe `dotenv.isInitialized` reads; updated `missingKeyMessage` |
| `lib/features/import_reviews/import_reviews_screen.dart` | Dialog uses `config.model`; removed unused import |

Already correct (no edits): `lib/core/providers/app_providers.dart`, `lib/services/openai_service.dart` (`_config.model` in `_chatBody`).

## User setup (3 lines)

1. `cp .env.example .env`
2. Set `OPENAI_API_KEY` (and optionally `OPENAI_MODEL`) in `.env`
3. `flutter run` (keep `.env` in pubspec assets; do not commit `.env`)
</response>
output_path: /Users/apple/.cursor/projects/Users-apple-Office-Work-Flutter-Training-review-classifier/agent-transcripts/8f7e9425-f174-412f-8363-8b7e6bea449f/subagents/d3cba733-d77e-4e99-bec4-71e64d567e7c.jsonl
</task>
</system_notification>
<user_query>The beginning of the above subagent result is already visible to the user. Perform any follow-up actions (if needed). DO NOT regurgitate or reiterate its result unless asked. If multiple subagents have now completed and none are still running, briefly summarize the findings and conclusions across all of them. Otherwise, if no follow-ups remain, end your response with a brief third-person confirmation that the subagent has completed. Don't repeat the same confirmation every time.</user_query>

---

**Cursor**

**Across the pipeline:** PRD and UX docs are in place, the v1 app is built (import → analysis → dashboard → export), and OpenAI is configured via `.env` with safe startup when the file is missing.

The duplicate `.env` pass only tightened error handling and import-screen copy; nothing else is pending.

You’re set to add your key and model in `.env` and run the app.

