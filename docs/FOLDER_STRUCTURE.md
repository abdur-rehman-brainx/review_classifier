# Review Classifier — Folder Structure Reference

| Field | Value |
|-------|-------|
| **Document Version** | 1.0 |
| **Companion** | `docs/ARCHITECTURE.md` |
| **UX source** | `docs/UX_FLOW_AND_WIREFRAMES.md` — **not present**; structure aligned to PRD §15.2 and Appendix A |

Copy-pasteable `lib/` tree for Prompt #4. Generated files (`*.freezed.dart`, `*.g.dart`) are omitted unless noted.

---

## Full `lib/` Tree

```
lib/
├── main.dart                          # Entry: WidgetsFlutterBinding, Hive init, ProviderScope, runApp
├── app.dart                           # MaterialApp.router, theme, locale
│
├── core/
│   ├── constants/
│   │   ├── app_constants.dart         # App name, max reviews (100), truncation length
│   │   ├── api_constants.dart         # OpenAI base URL, timeouts, batch sizes
│   │   └── storage_constants.dart     # Hive box names, schema version
│   ├── di/
│   │   └── providers.dart             # Root provider overrides, repository bindings
│   ├── errors/
│   │   ├── failure.dart               # Sealed Failure hierarchy
│   │   └── result.dart                # Result<T> type alias / sealed class
│   ├── extensions/
│   │   ├── datetime_extensions.dart
│   │   ├── severity_extensions.dart   # severity → SeverityBand label
│   │   └── string_extensions.dart     # theme normalize helper
│   ├── router/
│   │   ├── app_router.dart            # GoRouter config, shell + routes
│   │   ├── route_names.dart           # Stable route name constants
│   │   └── shell_scaffold.dart        # Bottom NavigationBar + StatefulShellRoute
│   ├── theme/
│   │   ├── app_theme.dart             # Material 3 ThemeData
│   │   └── category_colors.dart       # Semantic colors per ReviewCategory
│   ├── utils/
│   │   ├── debouncer.dart
│   │   ├── logger.dart                # Debug-only logging wrapper
│   │   └── uuid_generator.dart        # clientReviewId / sessionId
│   └── widgets/
│       ├── app_loading_indicator.dart
│       ├── empty_state.dart           # Shared empty illustration + CTA
│       ├── error_banner.dart
│       └── session_picker_chip.dart   # Optional shared session selector UI
│
├── domain/
│   ├── entities/
│   │   ├── analysis_session.dart
│   │   ├── raw_review.dart
│   │   ├── review_metadata.dart
│   │   ├── classification_result.dart
│   │   ├── classified_review.dart
│   │   ├── theme_group.dart
│   │   ├── product_insights.dart
│   │   ├── insight_recommendation.dart
│   │   ├── import_batch.dart
│   │   ├── app_settings.dart
│   │   ├── dashboard_snapshot.dart
│   │   └── analysis_progress_state.dart
│   ├── enums/
│   │   ├── review_category.dart
│   │   ├── sentiment.dart
│   │   ├── session_status.dart
│   │   ├── import_source_type.dart
│   │   └── severity_band.dart
│   ├── repositories/
│   │   ├── session_repository.dart
│   │   ├── review_repository.dart
│   │   ├── insights_repository.dart
│   │   ├── settings_repository.dart
│   │   └── analysis_job_repository.dart
│   └── services/
│       ├── classification_engine.dart
│       └── classification_validator.dart
│
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── hive_database.dart           # init, open boxes
│   │   │   ├── session_local_data_source.dart
│   │   │   ├── review_local_data_source.dart
│   │   │   ├── insights_local_data_source.dart
│   │   │   ├── settings_local_data_source.dart
│   │   │   └── analysis_job_local_data_source.dart
│   │   ├── remote/
│   │   │   └── openai_remote_data_source.dart
│   │   └── secure/
│   │       └── secure_storage_data_source.dart
│   ├── local/
│   │   └── adapters/
│   │       ├── analysis_session_adapter.dart
│   │       ├── raw_review_adapter.dart
│   │       ├── classified_review_adapter.dart
│   │       └── product_insights_adapter.dart
│   ├── dtos/
│   │   └── openai/
│   │       ├── chat_completion_request_dto.dart
│   │       ├── single_classification_response_dto.dart
│   │       ├── batch_classification_response_dto.dart
│   │       ├── product_insights_response_dto.dart
│   │       └── openai_error_dto.dart
│   ├── mappers/
│   │   ├── classification_dto_mapper.dart
│   │   ├── session_mapper.dart
│   │   └── insights_dto_mapper.dart
│   ├── repositories/
│   │   ├── session_repository_impl.dart
│   │   ├── review_repository_impl.dart
│   │   ├── insights_repository_impl.dart
│   │   ├── settings_repository_impl.dart
│   │   └── analysis_job_repository_impl.dart
│   └── services/
│       ├── openai_service.dart              # Facade: classify, batch, insights
│       └── openai_prompt_builder.dart       # System/user prompt assembly
│
└── features/
    ├── dashboard/
    │   ├── application/
    │   │   └── load_dashboard_use_case.dart
    │   ├── presentation/
    │   │   ├── providers/
    │   │   │   └── dashboard_providers.dart
    │   │   ├── screens/
    │   │   │   └── dashboard_screen.dart
    │   │   └── widgets/
    │   │       ├── category_chart.dart
    │   │       ├── sentiment_chart.dart
    │   │       ├── top_issues_list.dart
    │   │       ├── top_features_list.dart
    │   │       └── session_selector.dart
    │
    ├── import_reviews/
    │   ├── application/
    │   │   ├── parse_import_use_case.dart
    │   │   ├── create_draft_session_use_case.dart
    │   │   └── start_analysis_use_case.dart
    │   ├── domain/                          # Feature-local parsers (pure Dart)
    │   │   ├── paste_parser.dart
    │   │   ├── csv_parser.dart
    │   │   └── json_parser.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── import_providers.dart
    │       ├── screens/
    │       │   └── import_reviews_screen.dart
    │       └── widgets/
    │           ├── import_source_tabs.dart
    │           ├── paste_input_field.dart
    │           ├── file_pick_button.dart
    │           └── import_preview_list.dart
    │
    ├── analysis/
    │   ├── application/
    │   │   ├── analysis_orchestrator.dart
    │   │   ├── cancel_analysis_use_case.dart
    │   │   └── retry_failed_reviews_use_case.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── analysis_providers.dart
    │       ├── screens/
    │       │   └── analysis_progress_screen.dart
    │       └── widgets/
    │           ├── progress_header.dart
    │           └── failed_reviews_list.dart
    │
    ├── reviews/
    │   ├── application/
    │   │   └── list_reviews_use_case.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── reviews_providers.dart
    │       ├── screens/
    │       │   ├── reviews_screen.dart
    │       │   └── review_detail_screen.dart
    │       └── widgets/
    │           ├── review_tabs.dart
    │           ├── review_card.dart
    │           └── category_badge.dart
    │
    ├── issues/
    │   ├── application/
    │   │   └── load_theme_groups_use_case.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── issues_providers.dart
    │       ├── screens/
    │       │   ├── high_priority_screen.dart
    │       │   ├── feature_requests_screen.dart
    │       │   └── positive_feedback_screen.dart
    │       └── widgets/
    │           ├── theme_group_tile.dart
    │           └── expandable_group_list.dart
    │
    ├── insights/
    │   ├── application/
    │   │   └── generate_insights_use_case.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── insights_providers.dart
    │       ├── screens/
    │       │   └── insights_screen.dart
    │       └── widgets/
    │           ├── executive_summary_section.dart
    │           ├── recommendations_list.dart
    │           └── sentiment_overview_card.dart
    │
    ├── export/
    │   ├── application/
    │   │   └── export_session_use_case.dart
    │   ├── data/                            # Export is mostly I/O — keep builders here
    │   │   ├── csv_export_builder.dart
    │   │   ├── json_export_builder.dart
    │   │   └── pdf_export_builder.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── export_providers.dart
    │       ├── screens/
    │       │   └── export_screen.dart
    │       └── widgets/
    │           └── export_format_selector.dart
    │
    └── settings/
        ├── application/
        │   └── update_settings_use_case.dart
        └── presentation/
            ├── providers/
            │   └── settings_providers.dart
            ├── screens/
            │   └── settings_screen.dart
            └── widgets/
                ├── api_key_field.dart
                └── model_dropdown.dart
```

---

## `test/` Mirror (recommended)

```
test/
├── domain/
│   └── services/
│       ├── classification_engine_test.dart
│       └── classification_validator_test.dart
├── data/
│   ├── mappers/
│   │   └── classification_dto_mapper_test.dart
│   └── services/
│       └── openai_service_test.dart
├── features/
│   ├── import_reviews/
│   │   └── paste_parser_test.dart
│   └── analysis/
│       └── analysis_orchestrator_test.dart
└── widget/
    ├── dashboard_screen_test.dart
    └── import_reviews_screen_test.dart
```

---

## Project Root (non-`lib/`)

```
review_classifier/
├── docs/
│   ├── PRD.md
│   ├── ARCHITECTURE.md
│   ├── FOLDER_STRUCTURE.md
│   └── UX_FLOW_AND_WIREFRAMES.md    # Expected from Prompt #2 (missing)
├── assets/
│   └── .gitkeep                     # Optional: illustrations for empty states
├── .env.example                     # Prompt #4: placeholder keys only
├── pubspec.yaml
├── analysis_options.yaml
├── android/
├── ios/
└── test/
```

---

## Directory Quick Reference

| Directory | One-line description |
|-----------|------------------------|
| `lib/core/` | App-wide router, theme, errors, DI, shared widgets |
| `lib/domain/` | Business entities, repo contracts, pure engines |
| `lib/data/` | Hive, OpenAI, repository implementations, DTOs |
| `lib/features/dashboard/` | Metrics, charts, session picker |
| `lib/features/import_reviews/` | Paste/CSV/JSON import and analyze CTA |
| `lib/features/analysis/` | Batch pipeline, progress, cancel, retry |
| `lib/features/reviews/` | Tabbed list and review detail |
| `lib/features/issues/` | Grouped high priority / features / positive screens |
| `lib/features/insights/` | AI narrative and regenerate |
| `lib/features/export/` | PDF, CSV, JSON export and share |
| `lib/features/settings/` | API key, model, data wipe |
| `lib/features/*/application/` | Use cases and orchestration |
| `lib/features/*/presentation/` | Screens, widgets, Riverpod providers |
| `lib/data/dtos/openai/` | API JSON shapes only |
| `lib/data/local/adapters/` | Hive type adapters (codegen) |

---

## File Naming Conventions

| Suffix / pattern | Layer | Example |
|------------------|-------|---------|
| `*_screen.dart` | Presentation | `dashboard_screen.dart` |
| `*_providers.dart` | Presentation | `dashboard_providers.dart` |
| `*_use_case.dart` | Application | `start_analysis_use_case.dart` |
| `*_repository.dart` | Domain interface | `session_repository.dart` |
| `*_repository_impl.dart` | Data | `session_repository_impl.dart` |
| `*_data_source.dart` | Data | `session_local_data_source.dart` |
| `*_dto.dart` | Data | `batch_classification_response_dto.dart` |
| `*_mapper.dart` | Data | `session_mapper.dart` |
| `*_adapter.dart` | Data (Hive) | `analysis_session_adapter.dart` |
| `*.dart` entity | Domain | `classified_review.dart` |

---

## Generated Artifacts (do not commit hand-edits)

| Pattern | Generator |
|---------|-----------|
| `*.freezed.dart` | `freezed` |
| `*.g.dart` | `json_serializable`, `riverpod_generator`, `hive_generator` |

Run: `dart run build_runner build --delete-conflicting-outputs`

---

*See `docs/ARCHITECTURE.md` for layer rules, Riverpod graph, and implementation phases.*
