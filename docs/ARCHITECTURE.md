# Review Classifier — Architecture Document

| Field | Value |
|-------|-------|
| **Document Version** | 1.0 |
| **Status** | Ready for Implementation (Prompt #4) |
| **Product** | Review Classifier |
| **Platform** | Flutter 3.x (iOS, Android) |
| **Prerequisites** | `docs/PRD.md` v1.0 |
| **Last Updated** | June 3, 2026 |

---

## Document Inputs & Gaps

| Source | Status |
|--------|--------|
| `docs/PRD.md` | ✅ Primary requirements baseline |
| `docs/UX_FLOW_AND_WIREFRAMES.md` | ❌ **Not present** at architecture authoring time |

**UX derivation (until Prompt #2 wireframes land):** Navigation, shell layout, and deep-link parameters below are derived from PRD **FR-003**, **Appendix A (Screen Route Map)**, and user stories **US-DSH-01** through **US-EXP-01**. When `UX_FLOW_AND_WIREFRAMES.md` exists, reconcile route names, bottom-nav labels, empty/error copy, and delimiter UX against this doc and update the PRD/UX Alignment Table (Section 16).

**Project baseline:** Greenfield Flutter app — `lib/main.dart` counter template only; all feature code is net-new per PRD Section "Project Baseline Assessment".

---

## 1. Architecture Overview

Review Classifier follows **Clean Architecture** with a **feature-first** folder layout under `lib/`. Dependencies point **inward**: presentation → application → domain ← data. Infrastructure (OpenAI HTTP, Hive, secure storage) lives in `data/` and is accessed only through repository interfaces defined in `domain/`.

### 1.1 Layer Responsibilities

| Layer | Location | Owns | Must NOT |
|-------|----------|------|----------|
| **Presentation** | `lib/features/*/presentation/` | Widgets, screens, Riverpod UI notifiers, view models (UI state) | Call `dio` / OpenAI directly; parse Hive boxes |
| **Application** | `lib/features/*/application/` | Use cases, orchestration (analysis pipeline, import flow), DTO mapping to domain | Import Flutter widgets |
| **Domain** | `lib/domain/` | Entities, value objects, repository **interfaces**, pure business rules (grouping, sorting, dashboard scoring) | Depend on Flutter, `dio`, Hive |
| **Data** | `lib/data/` | Repository implementations, local/remote data sources, Freezed **data** models with persistence adapters | Depend on presentation |

**Shared cross-cutting:** `lib/core/` (router, theme, errors, constants, extensions) — no business rules.

### 1.2 Dependency Rule Diagram

```mermaid
flowchart TB
  subgraph presentation [Presentation Layer]
    UI[Screens & Widgets]
    PN[Riverpod Notifiers / Providers]
  end

  subgraph application [Application Layer]
    UC[Use Cases]
    AO[Analysis Orchestrator]
  end

  subgraph domain [Domain Layer]
    ENT[Entities & Enums]
    REPO_IF[Repository Interfaces]
    ENG[Classification Engine / Grouping]
  end

  subgraph data [Data Layer]
    REPO_IMPL[Repository Implementations]
    DS_LOCAL[Hive Data Sources]
    DS_REMOTE[OpenAI Remote Data Source]
    DTO[API DTOs + Mappers]
  end

  subgraph external [External Systems]
    OAI[OpenAI API]
    HIVE[(Hive Boxes)]
    SEC[flutter_secure_storage]
  end

  UI --> PN
  PN --> UC
  UC --> REPO_IF
  UC --> ENG
  REPO_IF -.-> REPO_IMPL
  REPO_IMPL --> DS_LOCAL
  REPO_IMPL --> DS_REMOTE
  DS_LOCAL --> HIVE
  DS_REMOTE --> OAI
  REPO_IMPL --> SEC
  ENG --> ENT
  UC --> ENT
```

**Rule:** `domain` has zero imports from `data` or `features`. `application` imports `domain` only. `data` implements `domain` interfaces and may import `domain` entity shapes or parallel mappers.

### 1.3 Composition Root

`lib/main.dart` → `ProviderScope` → `ReviewClassifierApp` → `MaterialApp.router` with `routerProvider` (GoRouter). All repository and service bindings are registered in `lib/core/di/providers.dart` (and feature-specific `*_providers.dart` files that export overrides for tests).

---

## 2. Feature Modules

Each feature is a vertical slice: `presentation/`, `application/`, and optionally feature-local widgets. Shared models live in `lib/domain/entities/`; feature-specific UI state stays in the feature.

| Module | Path | Responsibility | Key use cases |
|--------|------|----------------|---------------|
| **dashboard** | `lib/features/dashboard/` | Session summary, charts, top issues/features, session selector | `LoadDashboardForSession`, `WatchActiveSession` |
| **import_reviews** | `lib/features/import_reviews/` | Paste / CSV / JSON parse, preview, start analyze | `ParseImportSource`, `ValidateReviewCount`, `CreateDraftSession` |
| **analysis** | `lib/features/analysis/` | Progress UI, batch queue, cancel, retry failed | `RunClassificationPipeline`, `CancelAnalysis`, `RetryFailedReviews` |
| **reviews** | `lib/features/reviews/` | Tabbed classified list, review detail | `ListReviewsByCategory`, `SearchByTheme` (nice-to-have) |
| **insights** | `lib/features/insights/` | Executive AI summary, regenerate | `GenerateInsights`, `InvalidateInsights` |
| **export** | `lib/features/export/` | PDF / CSV / JSON generation & share | `ExportSession`, `BuildExportPayload` |
| **settings** | `lib/features/settings/` | API key, model, max reviews, clear data | `SaveApiKey`, `UpdateAppSettings` |
| **issues** (presentation grouping) | `lib/features/issues/` | High Priority, Feature Requests, Positive **grouped** screens | Reuses `ClassificationEngine` + `reviews` cards |
| **shared core** | `lib/core/` | Router, theme, errors, utils, widgets | — |

**Note:** PRD lists nine screens; **issues** is split into three routes (`/issues/high`, `/issues/features`, `/issues/positive`) but can share one `issues` feature folder with sub-routes.

---

## 3. Complete Folder Tree (`lib/`)

See **`docs/FOLDER_STRUCTURE.md`** for a copy-pasteable tree with one-line descriptions. Summary conventions:

| Pattern | Meaning |
|---------|---------|
| `*_screen.dart` | Route destination `Scaffold` / page |
| `*_controller.dart` or `*_notifier.dart` | Riverpod `AsyncNotifier` / `Notifier` |
| `*_providers.dart` | `@riverpod` / `Provider` declarations |
| `*_repository.dart` | Domain interface (`domain/`) or impl (`data/`) |
| `*.freezed.dart` / `*.g.dart` | Generated — never hand-edit |
| `*_dto.dart` | OpenAI request/response shapes (data layer only) |

### 3.1 Top-Level `lib/` Layout

```
lib/
├── main.dart
├── app.dart
├── core/
├── domain/
├── data/
├── services/                    # thin facades if needed; prefer data/datasources/remote
└── features/
    ├── dashboard/
    ├── import_reviews/
    ├── analysis/
    ├── reviews/
    ├── issues/
    ├── insights/
    ├── export/
    └── settings/
```

**Ownership principle:** If a file is only used by one feature, it lives under that feature. If used by 2+ features, promote to `domain/` or `core/`.

---

## 4. State Management (Riverpod 3)

### 4.1 Patterns

| Pattern | When to use | Example |
|---------|-------------|---------|
| `@riverpod` + codegen | Most providers; keeps DI testable | `sessionRepositoryProvider` |
| `AsyncNotifier` | Loading/error/data for async screens | `dashboardNotifierProvider(sessionId)` |
| `Notifier` | Synchronous UI state (tab index, expansion) | `reviewsTabIndexProvider` |
| `family` | Per-session or per-id state | `analysisProgressProvider(sessionId)` |
| `listen` / `ref.watch` | Widget rebuilds | Screens watch notifiers |
| `ref.invalidate` | After regenerate insights / delete session | Insights screen |

Use **`flutter_riverpod`** + **`riverpod_annotation`** + **`riverpod_generator`** (dev).

### 4.2 Global / Core Providers

| Provider | Type | Purpose |
|----------|------|---------|
| `goRouterProvider` | `Provider<GoRouter>` | Single router instance |
| `hiveInitProvider` | `FutureProvider<void>` | Await box open before UI |
| `secureStorageProvider` | `Provider<FlutterSecureStorage>` | API key |
| `settingsRepositoryProvider` | `Provider<SettingsRepository>` | Model, caps |
| `sessionRepositoryProvider` | `Provider<SessionRepository>` | CRUD sessions |
| `reviewRepositoryProvider` | `Provider<ReviewRepository>` | Classified reviews |
| `openAiServiceProvider` | `Provider<OpenAIService>` | Classification + insights |
| `classificationEngineProvider` | `Provider<ClassificationEngine>` | Pure grouping (domain) |
| `activeSessionIdProvider` | `NotifierProvider<ActiveSessionId, String?>` | Current dashboard context |

### 4.3 Feature Notifiers (per module)

**dashboard**

- `dashboardDataProvider(sessionId)` — `FutureProvider<DashboardSnapshot>`: aggregates via `ClassificationEngine` + repositories.
- `sessionListProvider` — `AsyncNotifier<List<AnalysisSession>>` for session selector.

**import_reviews**

- `importDraftProvider` — holds parsed `List<RawReview>`, source type, validation errors.
- `importParseProvider` — `AsyncNotifier` triggered on paste/file pick.

**analysis**

- `analysisPipelineProvider(sessionId)` — `AsyncNotifier<AnalysisProgressState>`; subscribes to orchestrator stream.
- `classificationQueueProvider(sessionId)` — internal; batch index, failed ids (application layer).

**reviews**

- `classifiedReviewsProvider(sessionId, categoryFilter?)` — `FutureProvider`.
- `reviewDetailProvider(sessionId, clientReviewId)` — `family`.

**issues** (high / features / positive)

- `themeGroupsProvider(sessionId, IssueViewType type)` — uses engine with category filter.

**insights**

- `productInsightsProvider(sessionId)` — `AsyncNotifier`; stale flag when classifications change.
- `insightsGenerationProvider(sessionId)` — wraps `generateInsights()` with loading/error.

**export**

- `exportJobProvider(sessionId)` — `AsyncNotifier<ExportResult>` for format + share.

**settings**

- `appSettingsProvider` — `AsyncNotifier<AppSettings>`.
- `apiKeyConfiguredProvider` — `FutureProvider<bool>` (non-empty secure storage).

### 4.4 Async Handling

- Use `AsyncValue.guard(() async { ... })` in notifiers for consistent loading/error.
- **Analysis progress:** expose `Stream<AnalysisProgressState>` from orchestrator; notifier `listen`s and updates state (enables cancel + resume).
- **Partial failure:** `AnalysisProgressState.status == partialFailure`; UI links to `failedReviewIdsProvider(sessionId)`.
- **Offline read:** repositories read Hive only — no network in dashboard/reviews providers.

### 4.5 Family Providers

```dart
// Illustrative — implement with @riverpod in Prompt #4
@riverpod
Future<DashboardSnapshot> dashboardData(DashboardDataRef ref, String sessionId) async { ... }

@riverpod
class AnalysisPipeline extends _$AnalysisPipeline {
  @override
  FutureOr<AnalysisProgressState> build(String sessionId) async { ... }
}
```

---

## 5. Routing (GoRouter)

### 5.1 Shell vs Stack

| Structure | Routes | Notes |
|-----------|--------|-------|
| **StatefulShellRoute** (bottom nav) | `/`, `/import`, `/reviews`, `/insights`, `/export` | PRD FR-003 primary tabs |
| **Stack routes** (no bottom bar) | `/analysis/:sessionId`, `/issues/*`, `/reviews/:clientReviewId`, `/settings` | Full-screen or drill-down |

Use `parentNavigatorKey` on stack routes so pushes cover the shell.

### 5.2 Route Table

| Name | Path | Screen | Query / extra params |
|------|------|--------|----------------------|
| `dashboard` | `/` | Dashboard | `?sessionId=` (optional; defaults to latest completed) |
| `import` | `/import` | Import Reviews | — |
| `analysisProgress` | `/analysis/:sessionId` | Analysis Progress | path `sessionId` |
| `reviews` | `/reviews` | Reviews (tabbed) | `?sessionId=`, `?tab=`, `?theme=` |
| `reviewDetail` | `/reviews/:clientReviewId` | Review detail | `?sessionId=` (required) |
| `highPriorityIssues` | `/issues/high` | High Priority Issues | `?sessionId=`, `?theme=` (deep link filter) |
| `featureRequests` | `/issues/features` | Feature Requests | `?sessionId=`, `?theme=` |
| `positiveFeedback` | `/issues/positive` | Positive Feedback | `?sessionId=`, `?theme=` |
| `insights` | `/insights` | AI Insights | `?sessionId=` |
| `export` | `/export` | Export | `?sessionId=` |
| `settings` | `/settings` | Settings | — |

**Tab enum mapping (`reviews`):** `all | high | regular | features | positive` → PRD tab names.

### 5.3 Redirects & Guards

| Condition | Redirect / behavior |
|-----------|-------------------|
| No sessions ever | `/` shows empty state; no redirect |
| `analysis` in `processing` for active import | Allow `/analysis/:sessionId`; optional banner on `/` |
| Export while processing | Disable export via state; route still reachable with disabled UI |
| Missing `sessionId` on detail routes | Redirect to `/` or resolve `activeSessionIdProvider` |
| Invalid API key on Analyze | Import screen shows error; `context.go('/settings')` on user action |

```dart
// Illustrative redirect
redirect: (context, state) {
  if (state.matchedLocation.startsWith('/export')) {
    final sessionId = state.uri.queryParameters['sessionId'];
    // read processing flag from repository — block in UI if processing
  }
  return null;
}
```

### 5.4 Deep Links (v1-ready)

- **Dashboard top issue tap** → `goNamed('highPriorityIssues', queryParameters: {'sessionId': id, 'theme': theme})`.
- **Top feature tap** → `featureRequests` with `theme`.
- **Reviews cross-link** → `reviews` with `tab` + `theme`.
- Use **stable route `name`s** for future `app_links`; paths match PRD Appendix A.

### 5.5 UX Flow (derived from PRD — pending wireframes)

```mermaid
flowchart LR
  Import["/import"] -->|Analyze| Analysis["/analysis/:id"]
  Analysis -->|Complete| Dashboard["/"]
  Dashboard --> High["/issues/high"]
  Dashboard --> Features["/issues/features"]
  Dashboard --> Positive["/issues/positive"]
  Dashboard --> Reviews["/reviews"]
  Shell["Bottom Nav Shell"] --- Dashboard
  Shell --- Import
  Shell --- Reviews
  Shell --- Insights["/insights"]
  Shell --- Export["/export"]
```

---

## 6. Data Layer

### 6.1 Local Storage Decision: **Hive**

| Criterion | Hive ✅ | Isar |
|-----------|---------|------|
| v1 scale (≤100 reviews × ~50 sessions) | Excellent | Overkill |
| Query pattern | Load session → aggregate in memory | Indexed queries |
| Setup / codegen | Lightweight boxes + adapters | Schema + generated Isar collections |
| Migrations | `schemaVersion` in app + manual box migration | Built-in versioning |
| PRD Section 14.1 | "Adequate with in-memory aggregation" | "Stronger indexed queries" |

**Decision:** Use **Hive** (`hive`, `hive_flutter`) with typed adapters for persisted Freezed models. Theme grouping and dashboard metrics run in **`ClassificationEngine`** (domain) after loading a session's reviews — no SQL-like queries required in v1.

**Secure storage:** API key only in **`flutter_secure_storage`** — never in Hive.

### 6.2 Hive Boxes

| Box name | Key type | Value type | Content |
|----------|----------|------------|---------|
| `sessions` | `String` (sessionId) | `AnalysisSession` adapter | Session metadata |
| `raw_reviews` | `clientReviewId` | `RawReview` | Immutable source text |
| `classified_reviews` | `clientReviewId` | `ClassifiedReview` | AI fields + link to session |
| `insights` | `sessionId` | `ProductInsights` | Narrative |
| `app_meta` | fixed keys | primitives | `schemaVersion`, counters |

**Indexes:** Maintain `sessionId → List<clientReviewId>` on session record or secondary key prefix `sessionId|clientReviewId` for bulk load.

### 6.3 Domain Entities (Freezed + json_serializable)

Location: `lib/domain/entities/` (immutable, no Hive annotations in domain — use DTO/adapters in `data/`).

| Model | Key fields |
|-------|------------|
| `AnalysisSession` | `id`, `createdAt`, `title`, `status`, `reviewCount`, `failedCount`, `appName?`, `insightsGeneratedAt?`, `promptVersion` |
| `RawReview` | `clientReviewId`, `sessionId`, `text`, `ReviewMetadata?` |
| `ReviewMetadata` | `rating?`, `date?`, `author?`, `platform?`, `version?` |
| `ClassificationResult` | `category`, `sentiment`, `severity`, `theme`, `summary`, `promptVersion`, `needsReview?` |
| `ClassifiedReview` | `raw` + `classification` + `failureReason?` |
| `ThemeGroup` | `theme`, `category`, `count`, `maxSeverity`, `avgSeverity`, `reviewIds`, `representativeSummary?` |
| `ProductInsights` | `sessionId`, `executiveSummary`, `recommendations[]`, `sentimentPercentages`, `promptVersion`, `generatedAt` |
| `InsightRecommendation` | `title`, `description`, `priority` |
| `ImportBatch` | `sessionId`, `sourceType`, `parsedAt`, `reviewIds[]` (transient pre-persist) |
| `AppSettings` | `model`, `maxReviewsPerSession`, `delimiter` (paste), `schemaVersion` |
| `DashboardSnapshot` | counts, chart DTOs, `topIssues`, `topFeatures` (computed, optional persist cache off) |

**Enums** (`lib/domain/enums/`): `ReviewCategory`, `Sentiment`, `SessionStatus`, `ImportSourceType`, `SeverityBand` (derived extension on `int`).

### 6.4 Repositories

| Interface (`domain/repositories/`) | Implementation (`data/repositories/`) | Data sources |
|-----------------------------------|---------------------------------------|--------------|
| `SessionRepository` | `SessionRepositoryImpl` | `SessionLocalDataSource` |
| `ReviewRepository` | `ReviewRepositoryImpl` | `ReviewLocalDataSource` |
| `InsightsRepository` | `InsightsRepositoryImpl` | `InsightsLocalDataSource` |
| `SettingsRepository` | `SettingsRepositoryImpl` | Hive `app_meta` + `SecureStorageDataSource` |
| `AnalysisJobRepository` | `AnalysisJobRepositoryImpl` | In-progress queue state in Hive (`job_state` box) |

**OpenAI** is not a repository interface exposed to UI — wrapped by `OpenAIService` (application/data boundary). Use cases call `OpenAIService` + repositories together in `AnalysisOrchestrator`.

### 6.5 Mappers

`lib/data/mappers/`: `ClassificationDtoMapper`, `SessionMapper`, `InsightsDtoMapper` — convert API JSON strings → domain entities; normalize category strings to enums.

---

## 7. OpenAI Service Layer

### 7.1 Placement

`lib/data/datasources/remote/openai_remote_data_source.dart` — low-level HTTP  
`lib/data/services/openai_service.dart` — `OpenAIService` facade used by application layer  
`lib/data/dtos/openai/` — request/response DTOs

### 7.2 Public API

```dart
abstract class OpenAIService {
  Future<Result<ClassificationResult, Failure>> classifyReview({
    required String text,
    required String clientReviewId,
    ReviewMetadata? metadata,
  });

  Future<Result<List<ClassifiedReview>, Failure>> analyzeBatchReviews({
    required List<RawReview> reviews,
    void Function(BatchProgress progress)? onProgress,
    CancellationToken? cancelToken,
  });

  Future<Result<ProductInsights, Failure>> generateInsights({
    required String sessionId,
    required InsightsInputPayload payload,
  });
}
```

### 7.3 HTTP Client

- **`dio`** with interceptors: auth header from secure storage, timeout 60s, retry on 5xx.
- **Endpoint:** `POST https://api.openai.com/v1/chat/completions`
- **JSON mode:** `response_format: { "type": "json_object" }`
- **Default model:** `gpt-4o-mini` (cost/latency); user override in settings.

### 7.4 DTOs

| DTO | Purpose |
|-----|---------|
| `ChatCompletionRequestDto` | model, messages, response_format, temperature |
| `SingleClassificationResponseDto` | maps PRD §9.3 |
| `BatchClassificationResponseDto` | `{ "reviews": [ { "clientReviewId", ... } ] }` per PRD §9.4 |
| `ProductInsightsResponseDto` | PRD §9.5 |
| `OpenAiErrorDto` | API error body for user messaging |

### 7.5 Prompt Strategy

| Call | System prompt highlights | User payload |
|------|-------------------------|--------------|
| **classifyReview** | Category rubric (PRD §11.1), severity 1–10, theme 3–80 chars, grounded summary | Single review text truncated to **2000 chars** + optional rating |
| **analyzeBatchReviews** | Same + explicit JSON array schema with `clientReviewId` per item | Up to **8 reviews** per request (tunable 5–10) |
| **generateInsights** | Executive tone; recommendations; percentages sum to 100 | Aggregated stats + top themes + ≤20 stratified summaries |

Store **`promptVersion`** constant (e.g. `classify_v1`, `insights_v1`) on each classification and insights record.

### 7.6 JSON Schema Enforcement

1. Request `json_object` response format.
2. Embed **JSON schema description** in system prompt (field names and allowed enum strings exactly as PRD §9.3).
3. On response: `jsonDecode` → `json_serializable` DTO → **validator** (`ClassificationValidator`):
   - category fuzzy map → enum; unknown → `regularPriorityIssue` + `needsReview: true`
   - severity clamp 1–10
   - sentiment enum parse
4. Invalid JSON: **retry** with stricter user message (max **2** retries per chunk), then mark reviews in chunk failed.

### 7.7 Batching, Retries, Rate Limits

| Parameter | Value |
|-----------|-------|
| Reviews per API request | **8** (PRD 5–10) |
| Parallel in-flight requests | **4** (PRD 3–5) |
| Max retries per chunk | **3** |
| 429 backoff | 1s → 2s → 4s → … cap **30s**; UI message "Rate limited — retrying in Xs" |
| Cancel | Stop scheduling; persist completed classifications (PRD OQ-12: **save partial**) |
| Pre-flight | Import screen estimates cost from `reviewCount × avgTokens × model hint` |

**Orchestrator:** `lib/features/analysis/application/analysis_orchestrator.dart` chunks `List<RawReview>`, schedules parallel `analyzeBatchReviews` / single fallback per failed chunk, updates `AnalysisJobRepository` after each chunk for **NFR-R02 resume**.

---

## 8. Classification Engine

Pure Dart in `lib/domain/services/classification_engine.dart` (no Flutter imports).

### 8.1 Responsibilities

| Method | Output |
|--------|--------|
| `groupByTheme(reviews, categoryFilter)` | `List<ThemeGroup>` |
| `sortGroupsForHighPriority(groups)` | PRD §11.3: max severity desc, count desc, theme A–Z |
| `sortGroupsForFeaturesOrPositive(groups)` | count desc, theme A–Z |
| `computeDashboardSnapshot(reviews)` | category counts, sentiment counts, top issues/features |
| `computeTopIssues(reviews, {limit: 5})` | PRD §11.4: High + Regular themes; score = `maxSeverity * 10 + count` |
| `computeTopFeatures(reviews, {limit: 5})` | Feature Request category only; count desc |
| `buildInsightsPayload(session, reviews)` | PRD §11.5 inputs |

### 8.2 Theme Normalization

```text
normalize(theme) = theme.trim().toLowerCase()
merge if normalize(a) == normalize(b)
```

No Levenshtein in v1 (PRD §11.3 optional v1.1).

### 8.3 Severity Bands

| Band | Range | UI label |
|------|-------|----------|
| Low | 1–3 | Low |
| Medium | 4–6 | Medium |
| High | 7–10 | High |

Extension: `int get severityBand` on domain entity or helper.

### 8.4 Dashboard Aggregation

On session load: repository fetches all `ClassifiedReview` for `sessionId` → engine recomputes snapshot (FR-032). **No chart cache** (PRD §14.2).

---

## 9. Dependency Graph

```mermaid
flowchart LR
  subgraph allowed [Allowed Dependencies]
    F[features/presentation]
    FA[features/application]
    D[domain]
    DT[data]
  end

  F --> FA
  F --> D
  FA --> D
  DT --> D
  FA --> DT
```

| From | To | Allowed |
|------|-----|---------|
| `features/*/presentation` | `application`, `domain`, `core` | ✅ |
| `features/*/application` | `domain`, `data` (via interfaces + services) | ✅ |
| `domain` | `core` (only pure utils if needed) | ✅ |
| `data` | `domain` | ✅ |
| `domain` | `data` | ❌ |
| `data` | `features` | ❌ |
| `features/A` | `features/B/presentation` | ❌ (share via `domain` or `core/widgets`) |

**Circular dependency prevention:** Interfaces live in `domain/repositories/`; implementations in `data/repositories/` bound in `core/di/`. OpenAI DTOs never imported in `domain/`.

---

## 10. `pubspec.yaml` Dependencies

Target versions compatible with **Flutter 3.38** / **Dart ^3.10.4** (apply in Prompt #4):

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

  # Routing & state
  go_router: ^17.3.0
  flutter_riverpod: ^3.3.1
  riverpod_annotation: ^3.0.0

  # Models & JSON
  freezed_annotation: ^3.0.0
  json_annotation: ^4.9.0

  # Networking
  dio: ^5.9.0

  # Local storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  flutter_secure_storage: ^9.2.4

  # UI & charts
  fl_chart: ^1.0.0

  # Export & files
  pdf: ^3.11.3
  printing: ^5.14.2
  file_picker: ^10.1.9
  path_provider: ^2.1.5
  share_plus: ^12.0.0

  # Utilities
  uuid: ^4.5.1
  intl: ^0.20.2
  collection: ^1.19.1
  flutter_dotenv: ^5.2.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  build_runner: ^2.5.4
  freezed: ^3.2.5
  json_serializable: ^6.9.5
  riverpod_generator: ^3.0.0
  custom_lint: ^0.8.0
  riverpod_lint: ^3.0.0
  hive_generator: ^2.0.1
  mocktail: ^1.0.4
```

**Not included (v1):** `isar`, `dartz` — sealed `Result` in `core/errors/` instead.

**HTTP note:** `dio` chosen over `http` for interceptors, cancel tokens, and retry policies (PRD allows either).

---

## 11. Code Generation

### 11.1 `build_runner` Setup

```yaml
# Add to pubspec — see Section 10
```

**Generate:**

```bash
dart run build_runner build --delete-conflicting-outputs
```

**Watch during development:**

```bash
dart run build_runner watch --delete-conflicting-outputs
```

### 11.2 Annotations

| Package | Files | Output |
|---------|-------|--------|
| `freezed` | `domain/entities/*.dart`, DTOs | `*.freezed.dart` |
| `json_serializable` | entities + DTOs with `fromJson` | `*.g.dart` |
| `riverpod_generator` | `*_providers.dart`, notifiers | `*.g.dart` |
| `hive_generator` | `data/local/adapters/*.dart` | `*.g.dart` adapters |

### 11.3 `analysis_options.yaml`

Enable `custom_lint` + `riverpod_lint` for provider rules.

### 11.4 `lib/` Exports

Optional barrel files only if they reduce import noise — not required for v1.

---

## 12. Environment & Secrets

| Secret | Storage | Never |
|--------|---------|-------|
| OpenAI API key | `flutter_secure_storage` | Hive, SharedPreferences, logs, exports |
| Model name / caps | Hive `app_meta` | — |

**Configuration options (pick one in Prompt #4):**

1. **Recommended:** User enters API key in Settings UI only (no `.env` in repo).
2. **Dev-only:** `flutter_dotenv` with `.env` in `.gitignore` for local testing.
3. **CI / flavors:** `--dart-define=OPENAI_API_KEY=...` read in `main.dart` only for debug builds.

**`.gitignore` must include:** `.env`, `*.env`, any key files.

**PRD NFR-S01:** No API key in export files or debug overlays in release builds.

---

## 13. Error Handling Strategy

### 13.1 Core Types (`lib/core/errors/`)

```dart
sealed class Failure {
  String get userMessage;
}

final class NetworkFailure extends Failure { ... }
final class RateLimitFailure extends Failure { Duration retryAfter; }
final class ApiKeyFailure extends Failure { ... }
final class ParseFailure extends Failure { ... }
final class StorageFailure extends Failure { ... }
final class ValidationFailure extends Failure { ... }
final class CancelledFailure extends Failure { ... }

typedef Result<T> = ({T? value, Failure? failure});
// Or use sealed class Result<T> { const factory Result.ok(T value); const factory Result.err(Failure f); }
```

Use **`Result<T>`** (or `AsyncValue` + mapped Failure) in use cases and services. Presentation maps `Failure` → `SnackBar` / inline error widgets per PRD FR-080–082.

### 13.2 User-Facing Messages

| Failure | Message pattern |
|---------|-----------------|
| 401 | "Invalid API key. Check Settings." |
| 429 | "Rate limited — retrying in {n}s" |
| Timeout | "Request timed out. Tap to retry." |
| Partial analysis | "{n} reviews failed. Tap to retry failed only." |
| JSON parse | "Could not read AI response. Retrying…" |

### 13.3 Logging

`debugPrint` / `logger` package optional — **never** log review text or API keys in release.

---

## 14. Testing Strategy

| Layer | Tool | Focus |
|-------|------|-------|
| **Unit** | `flutter_test`, `mocktail` | `ClassificationEngine` grouping/sorting; `ClassificationValidator`; DTO parsing; orchestrator chunking |
| **Unit** | mock `OpenAIService` | Use cases: import validation, analysis retry |
| **Widget** | `flutter_test` + `ProviderScope` overrides | Dashboard empty state; import validation UI; analysis progress states |
| **Integration** | `integration_test` (optional v1) | Hive round-trip; full pipeline with mocked Dio |
| **Golden** | optional | Chart widgets if flaky |

**Test layout:** mirror `lib/` under `test/` — e.g. `test/domain/services/classification_engine_test.dart`.

**Coverage priorities (PRD):** theme grouping sort orders, dashboard top-issue scoring, batch retry behavior, category enum normalization.

---

## 15. Implementation Order for Prompt #4

Phases minimize blocked work; complete each phase before the next unless noted.

| Phase | Deliverable | Depends on |
|-------|-------------|------------|
| **0 — Bootstrap** | pubspec (§10), `main.dart`, `app.dart`, theme, `ProviderScope`, empty router shell | — |
| **1 — Domain & codegen** | Entities, enums, failures, `ClassificationEngine` + unit tests | 0 |
| **2 — Storage** | Hive init, adapters, local data sources, repository impls | 1 |
| **3 — Settings** | Secure storage, settings screen, API key gating | 2 |
| **4 — OpenAI** | Dio client, DTOs, `OpenAIService`, validator, mock tests | 3 |
| **5 — Import** | Parsers (paste/CSV/JSON), draft session, preview UI | 2, 3 |
| **6 — Analysis** | Orchestrator, progress screen, cancel/resume/retry | 4, 5 |
| **7 — Dashboard** | Snapshot provider, fl_chart, session selector, empty state | 1, 2, 6 |
| **8 — Reviews** | Tabbed list, detail route, cards | 6, 7 |
| **9 — Issues** | Three grouped screens, shared group list widgets | 1, 8 |
| **10 — Insights** | `generateInsights` integration, regenerate, stale state | 4, 6, 7 |
| **11 — Export** | CSV/JSON/PDF services, share sheet | 7, 10 |
| **12 — Polish** | Redirects, partial-failure banners, accessibility, README | All |

**Screen build order (user-visible):** Settings (API key) → Import → Analysis Progress → Dashboard → Reviews → High Priority → Features → Positive → Insights → Export.

---

## 16. PRD / UX Alignment Table

| PRD ID | Requirement | Module(s) | Primary files (Prompt #4) |
|--------|-------------|-----------|---------------------------|
| FR-001 | GoRouter | `core/router` | `app_router.dart`, `route_names.dart` |
| FR-002 | AnalysisSession | `domain`, `data` | `analysis_session.dart`, `session_repository_impl.dart` |
| FR-003 | Bottom nav shell | `core/router` | `shell_scaffold.dart` |
| FR-010–015 | Import parsers | `import_reviews` | `paste_parser.dart`, `csv_parser.dart`, `json_parser.dart` |
| FR-020–025 | Classification | `data/services`, `analysis` | `openai_service.dart`, `analysis_orchestrator.dart` |
| FR-030–033 | Grouping & insights | `domain`, `insights` | `classification_engine.dart`, `generate_insights_use_case.dart` |
| FR-040–043 | Dashboard metrics | `dashboard` | `dashboard_notifier.dart`, chart widgets |
| FR-050–052 | Reviews UI | `reviews` | `reviews_screen.dart`, `review_card.dart` |
| FR-060–062 | Export | `export` | `export_service.dart`, `pdf_builder.dart` |
| FR-070–071 | Settings | `settings` | `settings_screen.dart`, `secure_storage_data_source.dart` |
| FR-080–082 | Errors | `core/errors` | `failure.dart`, UI mappers |
| US-DSH-01 | Dashboard summary | `dashboard` | — |
| US-IMP-01–04 | Import | `import_reviews` | — |
| US-PRG-01 | Progress | `analysis` | `analysis_progress_screen.dart` |
| US-REV-01 | Reviews tabs | `reviews` | — |
| US-HPI-01 | High priority groups | `issues` | `high_priority_screen.dart` |
| US-FTR-01 | Feature groups | `issues` | `feature_requests_screen.dart` |
| US-POS-01 | Positive groups | `issues` | `positive_feedback_screen.dart` |
| US-INS-01 | AI insights | `insights` | `insights_screen.dart` |
| US-EXP-01 | Export | `export` | `export_screen.dart` |
| NFR-R01–02 | Offline & resume | `data`, `analysis` | Hive job state + orchestrator |
| §9 Data model | Entities | `domain/entities` | All Freezed models |
| §10 OpenAI | Service | `data` | §7 this doc |
| §11 Rules | Engine | `domain/services` | `classification_engine.dart` |
| Appendix A routes | Navigation | `core/router` | §5 this doc |
| OQ-01 | Hive vs Isar | — | **Hive** (§6.1) |
| OQ-03 | Default model | `settings` | `gpt-4o-mini` |
| OQ-04 | Batch vs single | `analysis` | Multi-review batches of 8 |
| OQ-05 | Text truncation | `openai` | 2000 chars |
| OQ-12 | Cancel behavior | `analysis` | Save partial session |

**UX doc reconciliation:** When `UX_FLOW_AND_WIREFRAMES.md` is added, add rows for screen-specific empty/error states and update §5 route query params if wireframes specify different deep-link filters.

---

## Appendix A — ADR Summary

| ADR | Decision | Rationale |
|-----|----------|-----------|
| ADR-001 | Clean Architecture + feature folders | PRD NFR-M01, testability |
| ADR-002 | Hive over Isar | v1 scale; in-memory aggregation sufficient |
| ADR-003 | Riverpod 3 + codegen | PRD stack; async notifiers |
| ADR-004 | dio + Chat Completions JSON mode | Interceptors, PRD §10.2 |
| ADR-005 | Multi-review batch (8) + 4 parallel | Throughput vs rate limits |
| ADR-006 | Sealed `Failure` + `Result` | No extra FP package; clear UX mapping |
| ADR-007 | API key in secure storage only | NFR-S01 |
| ADR-008 | UX derived from PRD until wireframes exist | Prompt #2 gap |

---

## Appendix B — Related Documents

| Document | Path |
|----------|------|
| PRD | `docs/PRD.md` |
| Folder structure reference | `docs/FOLDER_STRUCTURE.md` |
| UX (pending) | `docs/UX_FLOW_AND_WIREFRAMES.md` |

---

*End of Architecture Document v1.0*
