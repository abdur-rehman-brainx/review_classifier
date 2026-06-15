# Product Requirements Document (PRD)

## Review Classifier — AI-Powered App Store Review Analysis

| Field | Value |
|-------|-------|
| **Document Version** | 1.0 |
| **Status** | Draft — Ready for Wireframes (Prompt #2) |
| **Product** | Review Classifier |
| **Platform** | Flutter (iOS, Android; desktop/web out of v1 scope) |
| **Author** | Product & Engineering (generated from specification) |
| **Last Updated** | June 3, 2026 |

---

## Project Baseline Assessment

The workspace at `review_classifier` is a **greenfield Flutter project**. The following baseline was verified at PRD authoring time:

| Area | Current State |
|------|---------------|
| **`lib/`** | Single file: `lib/main.dart` — default Flutter counter template |
| **`pubspec.yaml`** | SDK `^3.10.4`; dependencies: `flutter`, `cupertino_icons` only |
| **`docs/`** | Did not exist; created with this PRD |
| **Feature code** | None (no GoRouter, Riverpod, OpenAI, storage, or charts) |
| **README** | Generic Flutter starter text |

**Implication for delivery:** All product features, architecture, dependencies, and UX described in this PRD are **net-new**. Implementation (Prompt #4) will replace the template app entirely. Wireframes (Prompt #2) and architecture (Prompt #3) should assume no existing feature modules; the target folder structure in Section 15 is aspirational.

---

## 1. Executive Summary

**Review Classifier** is a production-oriented Flutter mobile application that helps product managers, mobile leads, and customer-success teams turn raw app store reviews (50–100 per analysis session) into actionable intelligence. Users import reviews via paste, CSV, or JSON, send them to OpenAI for structured classification (category, sentiment, severity, theme, summary), and explore results through a Material 3 dashboard with charts, grouped issue views, and AI-generated executive insights. Results can be exported as PDF, CSV, or JSON for stakeholder sharing.

Version 1 (v1) uses the **OpenAI API directly from the client** with no custom backend. Local persistence (Hive or Isar) retains analysis sessions for offline viewing of completed runs. The app is designed for batch review triage—not real-time store monitoring or multi-tenant enterprise administration.

This PRD defines functional and non-functional requirements, data contracts, classification rules, integration constraints, and a phased roadmap aligned with subsequent deliverables: wireframes (#2), architecture (#3), and implementation (#4).

---

## 2. Problem Statement & Goals

### 2.1 Problem Statement

Mobile teams receive hundreds of app store reviews across iOS and Android. Manual reading is slow, inconsistent, and poor at surfacing patterns (e.g., recurring crash themes vs. one-off praise). Spreadsheets and generic sentiment tools lack **product-specific taxonomy** (high-priority defects vs. feature asks vs. positive signals) and **severity-aware prioritization** needed for sprint planning and release decisions.

### 2.2 Product Goals

| Goal | Description |
|------|-------------|
| **G1 — Fast triage** | Classify 50–100 reviews in one session with clear progress and recoverable failures |
| **G2 — Actionable grouping** | Cluster similar issues by theme; rank by severity and frequency |
| **G3 — Stakeholder-ready output** | Dashboard metrics, AI insights narrative, and export formats for PM/design/leadership |
| **G4 — Trust & transparency** | Show per-review AI rationale fields (summary, theme, severity); allow drill-down from aggregates |
| **G5 — v1 simplicity** | Ship without custom backend; acceptable tradeoff: API key on device, client-side OpenAI calls |

### 2.3 Non-Goals (Problem Framing)

Solving real-time review ingestion from App Store Connect / Google Play APIs, team collaboration with roles, or guaranteed ML accuracy without human review—these are acknowledged limitations, not failures of v1.

---

## 3. Target Users & Personas

### 3.1 Primary Personas

| Persona | Role | Needs | Typical Session |
|---------|------|-------|-----------------|
| **Alex — Product Manager** | Owns roadmap & release notes | Top crashes, feature demand, sentiment trend, export for leadership | Weekly: paste 80 reviews post-release |
| **Sam — Mobile Engineering Lead** | Prioritizes bugs & tech debt | High-severity themes, severity-sorted groups, reproducible summaries | After spike in 1-star reviews |
| **Jordan — Customer Success / Support Lead** | Feeds product with user voice | Positive patterns, recurring complaints, plain-language insights | Monthly VOC digest |

### 3.2 Secondary Personas

| Persona | Role | v1 Fit |
|---------|------|--------|
| **Indie developer** | Solo app owner | Same flows; sensitive to API cost; may use smaller batches |
| **Consultant / agency analyst** | Reports for clients | Export-heavy; may run multiple saved sessions locally |

### 3.3 Assumed User Context

- Users can obtain review text exports or copy-paste from store dashboards / third-party tools.
- Users have or can create an **OpenAI API key** and accept usage-based billing.
- Users work on phone or tablet; primary layout is mobile-first portrait.

---

## 4. Success Metrics (KPIs)

### 4.1 Product KPIs (v1 — qualitative + lightweight quantitative)

| Metric | Target | Measurement Method |
|--------|--------|-------------------|
| **Time to first insight** | ≤ 5 min from app open to dashboard populated (100 reviews, good network) | Timed usability test |
| **Classification completion rate** | ≥ 95% of submitted reviews receive valid structured output | In-app telemetry / session logs (local) |
| **User-reported usefulness** | ≥ 4/5 on post-session prompt (optional v1.1) | In-app survey |
| **Export adoption** | ≥ 30% of completed sessions use at least one export | Local event counter |
| **Session return** | User opens a prior saved analysis within 7 days | Local storage read events |

### 4.2 Technical KPIs

| Metric | Target |
|--------|--------|
| **Analysis throughput** | 100 reviews classified within 10 minutes on mid-tier device (parallel batching, subject to OpenAI rate limits) |
| **App cold start** | < 2 s to interactive dashboard shell |
| **Crash-free sessions** | > 99.5% (Firebase/Crashlytics recommended post-MVP) |
| **Offline read** | 100% of completed session data viewable without network |

### 4.3 Business / Cost KPIs

| Metric | Guidance |
|--------|----------|
| **Cost per 100 reviews** | Documented estimate in-app (based on model + token assumptions); user confirms before analyze |
| **API error recovery** | Failed chunks retried; user can resume without re-uploading raw text |

---

## 5. Scope

### 5.1 In Scope (v1)

- Nine screens: Dashboard, Import, Analysis Progress, Reviews (tabbed), High Priority Issues, Feature Requests, Positive Feedback, AI Insights, Export
- Import: paste plain text, CSV, JSON (defined schemas)
- OpenAI: per-review classification, batch analysis, aggregate insights generation
- Categories: High Priority Issues, Regular Priority Issues, Feature Requests, Positive Reviews
- Grouping by `theme`; sorting by severity and count
- Dashboard charts (category distribution, sentiment) via `fl_chart`
- Local persistence of sessions (Hive or Isar — final choice in architecture doc)
- Export: PDF, CSV, JSON
- Material 3 UI, GoRouter navigation, Riverpod state/DI, Freezed + json_serializable models
- API key capture and secure local storage

### 5.2 Out of Scope (v1)

| Item | Rationale | Future Phase |
|------|-----------|--------------|
| Custom backend / proxy for OpenAI | Spec explicitly defers backend | v2 |
| Direct App Store / Play Store API sync | OAuth, quotas, platform policies | v2+ |
| Multi-user accounts, cloud sync, sharing links | Requires backend & auth | v2+ |
| Real-time monitoring / webhooks | Different product shape | v3 |
| Non-English auto-translation | Adds model complexity | v1.1 optional |
| Wireframes & architecture docs | Separate prompts #2, #3 | This PRD only |
| Automated test suite mandate | Implementation concern; recommended in #4 | #4 |
| Desktop / web targets | Mobile-first v1 | v2 |
| Custom model fine-tuning | Cost/complexity | v3 |

### 5.3 Assumptions Bound to Scope

- Review count per session: **50–100** (hard or soft max enforced in Import — see FRs)
- One active analysis job at a time
- English-language reviews dominate; model prompts optimized for English

---

## 6. User Stories with Acceptance Criteria

Stories are grouped by feature area. IDs use `US-<area>-<nn>`.

### 6.1 Onboarding & Settings (cross-cutting)

**US-SET-01 — Configure OpenAI API key**

As a user, I want to enter and save my OpenAI API key so the app can classify reviews.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | User can enter API key on first launch or via Settings |
| 2 | Key is stored using platform-appropriate secure storage (e.g., flutter_secure_storage) |
| 3 | Key is never displayed in full after save (masked) |
| 4 | Analyze is disabled until valid key format present (non-empty, reasonable length) |
| 5 | User can replace or delete key; deletion clears ability to run new analyses |

**US-SET-02 — Select OpenAI model (optional v1)**

As a user, I want to choose a supported model so I can balance cost vs. quality.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Default model documented in settings (e.g., `gpt-4o-mini` for classification) |
| 2 | Invalid model selection shows error before analysis starts |

---

### 6.2 Screen 1 — Dashboard

**US-DSH-01 — View session summary**

As Alex, I want to see counts and charts for the current (or latest) analysis session so I can grasp health at a glance.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Shows total reviews analyzed in session |
| 2 | Shows count per category: High Priority, Regular Priority, Feature Requests, Positive |
| 3 | Category distribution chart (e.g., pie or bar) using fl_chart |
| 4 | Sentiment distribution chart (Negative / Neutral / Positive) |
| 5 | "Top issues" list: up to 5 themes from High + Regular priority, sorted by severity then count |
| 6 | "Top features" list: up to 5 themes from Feature Requests, sorted by count |
| 7 | Empty state when no session exists; CTA navigates to Import |
| 8 | Tapping a top issue/theme navigates to relevant detail screen with filter applied |

**US-DSH-02 — Switch between saved sessions**

As a user, I want to select a past analysis session on the dashboard.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Session selector lists locally saved sessions (date, review count, app name optional) |
| 2 | Selecting session refreshes all dashboard widgets |

---

### 6.3 Screen 2 — Import Reviews

**US-IMP-01 — Paste reviews**

As a user, I want to paste review text so I can analyze without a file.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Multiline text field accepts pasted content |
| 2 | Parser splits into discrete reviews (rules: delimiter config — double newline, `---`, or numbered list; default documented) |
| 3 | Shows parsed count before analyze |
| 4 | Warns if count < 1 or > 100 |
| 5 | Stripping whitespace and empty entries |

**US-IMP-02 — Import CSV**

As a user, I want to upload/select a CSV file with reviews.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Supports CSV with headers: `review_text` required; optional: `rating`, `date`, `author`, `platform`, `version` |
| 2 | Invalid CSV shows actionable error (row number, column) |
| 3 | Preview first 3 parsed reviews |

**US-IMP-03 — Import JSON**

As a user, I want to import a JSON array of reviews.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Accepts array of objects with at least `text` or `review_text` field |
| 2 | Schema validation with user-readable errors |
| 3 | Preview parsed count |

**US-IMP-04 — Start analysis**

As a user, I want to tap **Analyze** to begin OpenAI processing.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Button disabled if no reviews, no API key, or count > max |
| 2 | Confirmation dialog shows estimated review count and cost hint |
| 3 | Navigates to Analysis Progress screen |
| 4 | Creates new session record in local storage (draft → processing) |

---

### 6.4 Screen 3 — Analysis Progress

**US-PRG-01 — Track batch progress**

As a user, I want to see processing state while reviews are classified.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Linear or stepped progress: `completed / total` |
| 2 | States: Queued, Processing, Completed, Partial Failure, Failed |
| 3 | Shows current batch index if batching |
| 4 | Cancel button stops further API calls; retains completed classifications |
| 5 | On success, auto-navigate to Dashboard (or offer Continue button) |
| 6 | Retry failed items without re-importing |

---

### 6.5 Screen 4 — Reviews (Tabbed List)

**US-REV-01 — Browse all classified reviews**

As a user, I want tabs to filter reviews by category.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Tabs: All, High Priority, Regular Priority, Features, Positive |
| 2 | Each review card shows: summary, theme, severity, sentiment, category badge |
| 3 | Expand or navigate to detail for full original review text |
| 4 | Sort default: severity desc, then date if available |
| 5 | Search/filter by theme keyword (v1 nice-to-have; include if low effort) |

---

### 6.6 Screen 5 — High Priority Issues

**US-HPI-01 — View grouped critical issues**

As Sam, I want themes of high-priority issues grouped and ranked.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Only reviews with category = High Priority Issue |
| 2 | Groups by `theme` (case-insensitive normalization) |
| 3 | Group header: theme name, issue count, max severity, avg severity |
| 4 | Sort groups: max severity desc, then count desc |
| 5 | Expand group to list contributing review cards |
| 6 | Tap review opens detail with original text + AI fields |

---

### 6.7 Screen 6 — Feature Requests

**US-FTR-01 — View grouped feature requests**

As Alex, I want to see what users are asking for by theme.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Only category = Feature Request |
| 2 | Grouped by theme; sorted by count desc |
| 3 | Shows representative summary per group |
| 4 | Navigate to Reviews tab filtered to theme |

---

### 6.8 Screen 7 — Positive Feedback

**US-POS-01 — View grouped positive themes**

As Jordan, I want to see what users love.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Only category = Positive Review |
| 2 | Grouped by theme; sorted by count desc |
| 3 | Sentiment predominantly Positive (allow Neutral edge cases per model) |

---

### 6.9 Screen 8 — AI Insights

**US-INS-01 — Read executive AI summary**

As Alex, I want a narrative summary of the session for leadership.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Sections: Executive Summary, Key Recommendations (bulleted), Sentiment Overview (% negative/neutral/positive) |
| 2 | Generated via `generateInsights()` after all reviews classified |
| 3 | Regenerate button re-calls API with cache invalidation warning |
| 4 | Loading and error states; insights stale if review set changed |
| 5 | Pull-to-refresh regenerates |

---

### 6.10 Screen 9 — Export

**US-EXP-01 — Export session results**

As a user, I want to share results in standard formats.

| # | Acceptance Criteria |
|---|---------------------|
| 1 | Formats: PDF, CSV, JSON |
| 2 | Export includes session metadata (id, date, totals) |
| 3 | PDF includes dashboard summary + top themes + insights excerpt |
| 4 | Share sheet / save to files (platform native) |
| 5 | Export disabled while analysis in progress |

---

## 7. Functional Requirements

Functional requirements are numbered **FR-xxx** for traceability.

### 7.1 Session & Navigation

| ID | Requirement |
|----|-------------|
| FR-001 | App SHALL use GoRouter for declarative routes among all 9 screens |
| FR-002 | App SHALL maintain one `AnalysisSession` entity per import/analyze flow |
| FR-003 | Bottom navigation or rail SHALL provide access to: Dashboard, Import, Reviews, Insights, Export (High Priority / Features / Positive accessible from Dashboard and Reviews) |
| FR-004 | Deep links optional in v1; route names stable for future linking |

### 7.2 Import & Parsing

| ID | Requirement |
|----|-------------|
| FR-010 | System SHALL accept 1–100 reviews per session (configurable max constant) |
| FR-011 | Paste parser SHALL split on configurable delimiters; default: blank line between reviews |
| FR-012 | CSV parser SHALL map `review_text` column; tolerate UTF-8 |
| FR-013 | JSON parser SHALL accept `{ "reviews": [ { "text": "..." } ] }` or top-level array |
| FR-014 | Each parsed review SHALL receive stable `clientReviewId` (UUID) before API calls |
| FR-015 | Original review text SHALL be persisted immutably for display and export |

### 7.3 Classification (OpenAI)

| ID | Requirement |
|----|-------------|
| FR-020 | For each review, system SHALL call `classifyReview()` and persist structured response |
| FR-021 | Batch path SHALL use `analyzeBatchReviews()` with chunk size per Section 10 |
| FR-022 | Response MUST conform to AI Review Schema (Section 9) |
| FR-023 | Invalid JSON from model SHALL trigger retry (max 2) then mark review failed |
| FR-024 | Category assignment MUST follow Classification Rules (Section 11) |
| FR-025 | Severity MUST be integer 1–10 inclusive |

### 7.4 Aggregation & Grouping

| ID | Requirement |
|----|-------------|
| FR-030 | System SHALL compute theme groups within each category screen |
| FR-031 | Theme normalization: trim, lowercase compare, merge exact match after normalization |
| FR-032 | Dashboard aggregates SHALL recompute on session load from stored review classifications |
| FR-033 | `generateInsights()` SHALL run after batch classification completes (or on user demand) |

### 7.5 Dashboard & Charts

| ID | Requirement |
|----|-------------|
| FR-040 | Category chart data SHALL match counts from persisted classifications |
| FR-041 | Sentiment chart SHALL include all reviews with valid sentiment enum |
| FR-042 | Top issues SHALL combine High + Regular priority themes; rank by max severity, then count |
| FR-043 | Top features SHALL use Feature Request category only |

### 7.6 Reviews UI

| ID | Requirement |
|----|-------------|
| FR-050 | Tab counts SHALL reflect live session data |
| FR-051 | Review cards SHALL show category color/icon per Material 3 semantic colors |
| FR-052 | Severity SHALL display label (Low/Medium/High) derived from bands in Section 11 |

### 7.7 Export

| ID | Requirement |
|----|-------------|
| FR-060 | CSV export SHALL include one row per review with all AI fields + original text |
| FR-061 | JSON export SHALL include session, reviews, groups, and insights objects |
| FR-062 | PDF export SHALL be human-readable, paginated, branded with app name and date |

### 7.8 Settings & API Key

| ID | Requirement |
|----|-------------|
| FR-070 | API key required for network classification |
| FR-071 | Settings SHALL expose: API key, model selection, max reviews, clear all data |

### 7.9 Error Handling (User-Facing)

| ID | Requirement |
|----|-------------|
| FR-080 | Network errors SHALL show retry affordance |
| FR-081 | Rate limit (429) SHALL backoff and resume with user-visible message |
| FR-082 | Partial session success SHALL be navigable; failed reviews listed |

---

## 8. Non-Functional Requirements

### 8.1 Performance

| ID | Requirement |
|----|-------------|
| NFR-P01 | UI interactions SHALL maintain 60 fps on target devices for scrolling lists up to 100 items |
| NFR-P02 | Dashboard charts SHALL render within 500 ms of session data available locally |
| NFR-P03 | Batch API concurrency SHALL default to 3–5 parallel requests (architecture tuning) to balance speed and rate limits |

### 8.2 Security & Privacy

| ID | Requirement |
|----|-------------|
| NFR-S01 | OpenAI API key SHALL NOT be logged or included in exports |
| NFR-S02 | Review text may contain PII; user warned on first analyze; no telemetry upload of review content in v1 |
| NFR-S03 | HTTPS only for OpenAI calls |
| NFR-S04 | Optional app passcode / biometrics for opening app — out of v1 unless trivial |

### 8.3 Reliability & Offline

| ID | Requirement |
|----|-------------|
| NFR-R01 | Completed sessions SHALL be fully browsable offline |
| NFR-R02 | In-progress analysis SHALL resume after app kill if local state persisted |
| NFR-R03 | New analysis requires network connectivity |

### 8.4 Usability & Accessibility

| ID | Requirement |
|----|-------------|
| NFR-U01 | Material 3 dynamic color where platform supports |
| NFR-U02 | Text scaling supported; charts have text alternatives in lists |
| NFR-U03 | Minimum touch target 48dp |

### 8.5 Maintainability

| ID | Requirement |
|----|-------------|
| NFR-M01 | Feature-first folder structure per Section 15 |
| NFR-M02 | Immutable models via Freezed; JSON via json_serializable |
| NFR-M03 | Riverpod providers for DI and test seams |

### 8.6 Compliance

| ID | Requirement |
|----|-------------|
| NFR-C01 | OpenAI usage policy adherence; user responsible for data sent to API |
| NFR-C02 | App Store privacy nutrition labels must disclose data sent to third-party AI if published |

---

## 9. Data Model & AI Schema

### 9.1 Core Entities

| Entity | Description | Key Fields |
|--------|-------------|------------|
| `AnalysisSession` | One import/analyze run | `id`, `createdAt`, `status`, `reviewCount`, `insightsId?` |
| `RawReview` | User-provided input | `clientReviewId`, `sessionId`, `text`, `metadata?` |
| `ClassifiedReview` | Raw + AI output | all RawReview fields + `classification` |
| `ThemeGroup` | Aggregated view | `theme`, `category`, `count`, `maxSeverity`, `avgSeverity`, `reviewIds[]` |
| `ProductInsights` | AI narrative | `sessionId`, `executiveSummary`, `recommendations[]`, `sentimentPercentages` |
| `AppSettings` | User config | `apiKeyRef`, `model`, `maxReviewsPerSession` |

### 9.2 Enums

**ReviewCategory** (stored value → display):

| Enum Value | Display Label |
|------------|---------------|
| `highPriorityIssue` | High Priority Issue |
| `regularPriorityIssue` | Regular Priority Issue |
| `featureRequest` | Feature Request |
| `positiveReview` | Positive Review |

**Sentiment**:

| Value |
|-------|
| `negative` |
| `neutral` |
| `positive` |

**SeverityBand** (derived, not stored):

| Band | Range |
|------|-------|
| Low | 1–3 |
| Medium | 4–6 |
| High | 7–10 |

**SessionStatus**:

| Value |
|-------|
| `draft` |
| `processing` |
| `completed` |
| `partialFailure` |
| `failed` |

### 9.3 AI Response Schema (Per Review)

Model output MUST validate against this contract (JSON Schema conceptually):

```json
{
  "category": "High Priority Issue",
  "sentiment": "Negative",
  "severity": 9,
  "theme": "Camera Crash",
  "summary": "Camera crashes while uploading photos"
}
```

| Field | Type | Constraints |
|-------|------|-------------|
| `category` | string | One of: `High Priority Issue`, `Regular Priority Issue`, `Feature Request`, `Positive Review` |
| `sentiment` | string | One of: `Negative`, `Neutral`, `Positive` |
| `severity` | integer | 1–10 |
| `theme` | string | 3–80 chars; short noun phrase |
| `summary` | string | 1–2 sentences; ≤ 280 chars recommended |

**Prompt instruction constraints:** Model must not invent review facts; summary must be grounded in provided text.

### 9.4 Batch Classification Response (Optional optimization)

If batching multiple reviews in one API call:

```json
{
  "reviews": [
    {
      "clientReviewId": "uuid",
      "category": "Regular Priority Issue",
      "sentiment": "Negative",
      "severity": 5,
      "theme": "Slow Loading",
      "summary": "App takes long to open on older phones"
    }
  ]
}
```

### 9.5 Product Insights Schema

```json
{
  "executiveSummary": "string (2-4 paragraphs max in prompt)",
  "recommendations": [
    {
      "title": "string",
      "description": "string",
      "priority": "High | Medium | Low"
    }
  ],
  "sentimentPercentages": {
    "negative": 42.5,
    "neutral": 10.0,
    "positive": 47.5
  }
}
```

Percentages MUST sum to ~100 (± 0.5 rounding tolerance).

### 9.6 CSV Import Contract

| Column | Required | Notes |
|--------|----------|-------|
| `review_text` | Yes | Body |
| `rating` | No | 1–5 |
| `date` | No | ISO 8601 |
| `author` | No | |
| `platform` | No | ios / android |
| `version` | No | app version |

### 9.7 JSON Import Contract

```json
{
  "appName": "Optional App Name",
  "reviews": [
    {
      "text": "Review body",
      "rating": 2,
      "date": "2026-05-01T00:00:00Z"
    }
  ]
}
```

---

## 10. OpenAI Integration Requirements

### 10.1 Service Interface (Application Layer)

The `OpenAIService` (or equivalent) SHALL expose:

| Method | Purpose | Input | Output |
|--------|---------|-------|--------|
| `classifyReview()` | Single review classification | `text`, `clientReviewId` | `ClassificationResult` |
| `analyzeBatchReviews()` | Chunked parallel classification | `List<RawReview>` | `List<ClassifiedReview>` |
| `generateInsights()` | Session-level narrative | Aggregated stats + sample summaries | `ProductInsights` |

### 10.2 API Configuration

| Setting | Requirement |
|---------|-------------|
| **Endpoint** | OpenAI Chat Completions or Responses API (architecture doc selects; JSON mode required) |
| **JSON mode** | `response_format: { type: "json_object" }` or schema-guided equivalent |
| **System prompt** | Includes category definitions, severity rubric, theme rules |
| **User payload** | Review text truncated to token limit (e.g., 2k chars) with ellipsis |

### 10.3 Batching Strategy

| Parameter | Recommended v1 Value |
|-----------|---------------------|
| Reviews per API request (batch mode) | 5–10 (tune to token limits) |
| Parallel requests | 3–5 |
| Inter-batch delay on 429 | Exponential backoff: 1s, 2s, 4s, max 30s |
| Max retries per review | 3 |
| Timeout per request | 60s |

### 10.4 Rate Limits & Cost Control

| Requirement | Detail |
|-------------|--------|
| Pre-flight estimate | Show `reviewCount × estimated tokens × price hint` before Analyze |
| Hard stop | User cannot exceed 100 reviews per session |
| 429 handling | Pause queue, display "Rate limited — retrying in Xs" |
| Insufficient quota | Clear error with link to OpenAI billing |
| Token logging | Debug-only; never in production UI |

### 10.5 Error Handling

| Error Type | Behavior |
|------------|----------|
| JSON parse failure | Retry with stricter prompt; then mark failed |
| Timeout | Retry once; then failed |
| 401 | Prompt to check API key in Settings |
| 5xx | Retry with backoff |
| Content policy refusal | Mark review failed; show message |

### 10.6 Prompt Versioning

Store `promptVersion` string on each `ClassifiedReview` and `ProductInsights` for reproducibility and regeneration behavior.

---

## 11. Classification Rules & Business Logic

### 11.1 Category Decision Rubric (for prompts and validation)

| Category | When to assign | Examples |
|----------|----------------|----------|
| **High Priority Issue** | Crashes, login/payment failures, data loss, app not opening, security | "App crashes on launch", "Can't log in", "Payment charged twice" |
| **Regular Priority Issue** | Slow loading, minor bugs, UI glitches, performance (non-blocking) | "Scrolling lag", "Button misaligned" |
| **Feature Request** | New capability asks | Dark mode, watch support, export, offline |
| **Positive Review** | Praise, great UX, onboarding, support, useful features | "Love the new design", "Great customer service" |

**Validation rule:** If model returns unknown category string, map via fuzzy table or re-prompt once; else default to `regularPriorityIssue` and flag `needsReview` (internal flag).

### 11.2 Severity Mapping

| Severity | Band | Typical use |
|----------|------|-------------|
| 1–3 | Low | Cosmetic, nice-to-have |
| 4–6 | Medium | Degraded experience |
| 7–10 | High | Blocks core flows, data/security risk |

**Cross-rule:** High Priority Issue category SHOULD correlate with severity ≥ 7; if not, UI may show "severity mismatch" indicator (optional).

### 11.3 Theme Grouping Logic

1. Normalize theme: `trim().toLowerCase()`
2. Merge keys: exact match after normalization
3. Optional v1.1: Levenshtein merge > 85% similarity (out of v1 unless specified in architecture)

**Group sort (High Priority screen):**

1. `max(severity)` descending  
2. `count` descending  
3. `theme` A–Z tiebreaker  

**Group sort (Feature / Positive):**

1. `count` descending  
2. `theme` A–Z  

### 11.4 Dashboard "Top Issues" Logic

Include themes from categories: High Priority + Regular Priority. Score = `maxSeverity × 10 + count`. Return top 5.

### 11.5 Insights Generation Inputs

Send to `generateInsights()`:

- Total counts per category  
- Top 10 themes by count (all categories)  
- Sentiment distribution  
- Up to 20 representative summaries (stratified by category)  

---

## 12. Analytics & Dashboard Requirements

### 12.1 Metric Definitions

| Metric | Formula |
|--------|---------|
| Total reviews | `count(classifiedReviews)` |
| Category count | Filter by `category` |
| Sentiment % | `count(sentiment) / total × 100` |
| Top issue theme score | See 11.4 |

### 12.2 Chart Specifications

| Chart | Type | Data Source |
|-------|------|-------------|
| Category distribution | Pie or donut (fl_chart) | Category counts |
| Sentiment distribution | Bar chart | Sentiment enum counts |
| Optional v1.1 | Severity histogram | Severity bands |

### 12.3 Empty & Partial States

| State | UI |
|-------|-----|
| No session | Illustration + "Import reviews" CTA |
| Processing | Dashboard shows last completed session with banner "Analysis in progress" |
| Partial failure | Badge on Dashboard with failed count link to retry list |

---

## 13. Export Requirements

### 13.1 CSV Export

**Filename:** `review_classifier_{sessionId}_{yyyyMMdd}.csv`

| Column | Description |
|--------|-------------|
| `session_id` | UUID |
| `client_review_id` | UUID |
| `original_text` | Full review |
| `category` | Display label |
| `sentiment` | |
| `severity` | 1–10 |
| `severity_band` | Low/Medium/High |
| `theme` | |
| `summary` | AI summary |
| `rating` | Optional metadata |
| `date` | Optional metadata |
| `platform` | Optional |

### 13.2 JSON Export

**Filename:** `review_classifier_{sessionId}_{yyyyMMdd}.json`

Root object:

```json
{
  "exportVersion": "1.0",
  "session": { },
  "summary": {
    "categoryCounts": { },
    "sentimentPercentages": { }
  },
  "themeGroups": [ ],
  "reviews": [ ],
  "insights": { }
}
```

### 13.3 PDF Export

**Sections (in order):**

1. Cover: App name, session date, total reviews  
2. Executive summary (from ProductInsights)  
3. Category & sentiment summary tables  
4. Top 10 issues (theme, count, severity)  
5. Top 10 feature requests  
6. Top 5 positive themes  
7. Recommendations list  
8. Appendix: optional condensed review table (paginated; truncate long text)  

**Formatting:** A4/Letter adaptable; page numbers; generated timestamp footer.

---

## 14. Local Storage Requirements

### 14.1 Technology Choice

Architecture doc (Prompt #3) SHALL choose **Hive** or **Isar** based on query needs:

| Consideration | Hive | Isar |
|---------------|------|------|
| Query theme groups | Adequate with in-memory aggregation | Stronger indexed queries |
| Schema migrations | Manual | Built-in versioning |
| **PRD preference** | Either acceptable for v1 | |

### 14.2 Persistence Scope

| Data | Persisted | Notes |
|------|-----------|-------|
| RawReview | Yes | |
| ClassifiedReview | Yes | |
| ProductInsights | Yes | |
| AnalysisSession metadata | Yes | |
| AppSettings (excl. raw API key) | Yes | Key in secure storage |
| In-progress job state | Yes | For resume |
| Chart cache | No | Derive on load |

### 14.3 CRUD Operations

| Operation | Requirement |
|-----------|-------------|
| List sessions | Newest first |
| Delete session | Swipe or menu; confirmation |
| Clear all data | Settings; double confirmation |
| Storage limit | Soft warn at 50 sessions (optional) |

### 14.4 Migration

`schemaVersion` field on app launch; v1 starts at `1`.

---

## 15. Dependencies & Technical Constraints

### 15.1 Required Stack (from specification)

| Layer | Package / Technology |
|-------|---------------------|
| UI Framework | Flutter, Material 3 |
| Routing | go_router |
| State / DI | flutter_riverpod |
| Models | freezed, freezed_annotation |
| Serialization | json_serializable, json_annotation |
| Charts | fl_chart |
| HTTP | http or dio (architecture choice) |
| Secure storage | flutter_secure_storage |
| Local DB | hive + hive_flutter OR isar |
| Export PDF | pdf, printing (or equivalent) |
| File pick | file_picker |
| Codegen | build_runner |

### 15.2 Target Folder Structure (Reference for #3 / #4)

```
lib/
  core/           # theme, router, constants, utils, errors
  features/
    dashboard/
    import_reviews/
    analysis/
    reviews/
    insights/
    export/
  models/         # freezed entities
  services/       # openai_service, export_service
  repositories/   # session_repository, review_repository
```

### 15.3 Platform Constraints

| Constraint | Detail |
|------------|--------|
| Min iOS | 13+ (align with Flutter default) |
| Min Android | API 21+ |
| Dart SDK | ^3.10.4 per current pubspec |

### 15.4 Current Project Gap

All dependencies in Section 15.1 must be added during implementation; only template dependencies exist today.

---

## 16. Risks, Assumptions, Dependencies

### 16.1 Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| API key in client | Key extraction, abuse | Secure storage, user education, optional proxy in v2 |
| OpenAI cost overrun | User bill shock | Pre-analyze estimate, review cap, cheaper default model |
| Model inconsistency | Wrong category/severity | Prompt versioning, validation rules, manual recategorize v1.1 |
| Rate limits | Slow/failed runs | Backoff, batching, resumable queue |
| PII in reviews | Privacy exposure | Disclaimer, no cloud storage in v1 |
| Store rejection | AI data disclosure | Privacy policy & App Store questionnaire |
| Large PDF export | OOM on device | Paginate; limit appendix rows |

### 16.2 Assumptions

- Users legally obtained review text they upload.
- OpenAI API remains available with JSON structured output.
- English reviews; model performs adequately without translation.
- 50–100 reviews is sufficient for MVP value.
- Users accept client-side API calls for v1.

### 16.3 Dependencies

| Dependency | Owner |
|------------|-------|
| OpenAI API account & billing | User |
| Flutter SDK 3.10+ | Engineering |
| Prompt #2 wireframes | Design/PM |
| Prompt #3 architecture | Engineering |
| Prompt #4 implementation | Engineering |

---

## 17. Release Phases / Roadmap

Aligned with user prompt sequence:

| Phase | Prompt | Deliverable | PRD Scope |
|-------|--------|-------------|-----------|
| **Phase 0** | #1 (this doc) | PRD | Requirements baseline ✅ |
| **Phase 1** | #2 | Wireframes (9 screens) | UX flows, component states, empty/error |
| **Phase 2** | #3 | Architecture doc | Folder structure, Riverpod graph, OpenAI + storage design, ADRs |
| **Phase 3** | #4 | Implementation | All FRs, NFRs, tests, pubspec dependencies |
| **Phase 4** | Post-v1 | Hardening | Crashlytics, analytics, localization |

### 17.1 v1.0 Release Checklist (Exit Criteria)

- [ ] All 9 screens functional with GoRouter
- [ ] Import paste/CSV/JSON with validation
- [ ] 50–100 review analysis with progress and retry
- [ ] Dashboard charts and top lists accurate
- [ ] Grouped views for High Priority, Features, Positive
- [ ] AI Insights generation
- [ ] PDF/CSV/JSON export
- [ ] Local session persistence and offline read
- [ ] API key secure storage
- [ ] README: setup, API key, cost notice

### 17.2 v1.1 (Fast Follow)

- Search/filter on Reviews  
- Manual recategorize single review  
- Theme fuzzy merge  
- In-app feedback survey  

### 17.3 v2 (Platform)

- Backend proxy for API key  
- Store API connectors  
- Cloud sync & team workspaces  

---

## 18. Open Questions

| ID | Question | Owner | Decision Needed By |
|----|----------|-------|-------------------|
| OQ-01 | Hive vs Isar for local storage? | Architect (#3) | Architecture phase |
| OQ-02 | Exact paste delimiter strategy — user configurable? | PM/UX (#2) | Wireframes |
| OQ-03 | Default OpenAI model (`gpt-4o-mini` vs `gpt-4o`)? | Engineering | Architecture |
| OQ-04 | Batch API: one review per call vs multi-review JSON array? | Engineering | Architecture (cost/latency tradeoff) |
| OQ-05 | Maximum original review text length before truncation? | PM/Engineering | Architecture (token budget) |
| OQ-06 | Should High Priority screen include severity mismatch warnings? | PM | Wireframes |
| OQ-07 | PDF library choice and brand template? | Design | Implementation |
| OQ-08 | Session naming: user-editable title vs auto timestamp? | PM | Wireframes |
| OQ-09 | Regenerate insights: overwrite or version history? | PM | v1 vs v1.1 |
| OQ-10 | App distribution: internal only vs public stores (privacy policy)? | PM/Legal | Pre-release |
| OQ-11 | Include optional `rating` from CSV in severity prompt weighting? | PM/Data | Architecture |
| OQ-12 | Cancel analysis: discard session or save partial? | PM | Wireframes (recommend: save partial) |

---

## Appendix A — Screen Route Map (Informational)

| Screen | Suggested Route | Primary Actions |
|--------|-----------------|-----------------|
| Dashboard | `/` | View metrics, navigate to details |
| Import | `/import` | Paste/upload, Analyze |
| Analysis Progress | `/analysis/:sessionId` | Monitor, cancel, retry |
| Reviews | `/reviews` | Tab filter, detail |
| High Priority Issues | `/issues/high` | Expand groups |
| Feature Requests | `/issues/features` | Expand groups |
| Positive Feedback | `/issues/positive` | Expand groups |
| AI Insights | `/insights` | Read, regenerate |
| Export | `/export` | Select format, share |

---

## Appendix B — Glossary

| Term | Definition |
|------|------------|
| **Theme** | Short label grouping similar feedback (e.g., "Camera Crash") |
| **Session** | One user import + classification + optional insights run |
| **Classification** | Structured AI output per review |
| **Insights** | Session-level AI narrative and recommendations |

---

## Document Approval

| Role | Name | Date | Signature |
|------|------|------|-----------|
| Product Manager | | | |
| Engineering Lead | | | |
| Design Lead | | | |

---

*End of PRD v1.0*
