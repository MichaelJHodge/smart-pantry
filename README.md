# Smart Pantry V3

Smart Pantry V3 is a modular household food intelligence platform. It extends V2 with automation and behavioral intelligence while preserving Clean Architecture boundaries.

## Product Direction

- Minimize manual pantry entry.
- Ingest receipts and propose pantry updates.
- Predict depletion using consumption trends.
- Reduce waste with weekly insight reporting.
- Optimize recipes with substitutions and expiring-item prioritization.
- Support multi-person household constraints.

## Architecture

Clean Architecture with strict layering and Riverpod state boundaries:

- `lib/core`: shared primitives (`errors`, `network`, `utils`)
- `lib/features/*/data`: DTOs, local models, data sources, repository implementations
- `lib/features/*/domain`: entities, repository abstractions, use cases, domain services
- `lib/features/*/presentation`: Riverpod state + screens/widgets
- `lib/shared/widgets`: reusable UI components
- `lib/core/theme`: design tokens and centralized app theme
- `lib/features/intelligence`: V3 automation/intelligence domain, providers, and screens

State management: Riverpod (`StateNotifierProvider`, `Provider`, `StateProvider`)  
Modeling: Freezed + JSON Serializable  
Persistence: Isar  
Networking: Dio  
AI abstraction: `AIProvider` + `AIOrchestrator`

## V3 Intelligence Layers

### Tier 1: Core Automation

- `ReceiptIngestionService`
  - Parses raw receipt text.
  - Includes confidence scoring per line.
  - Maps normalized product names to pantry categories.
  - Applies default shelf-life windows.
  - Produces `Receipt`, `ReceiptItem`, `PriceHistoryEntry`, and pantry upsert candidates.
- `ConsumptionEngine`
  - Deducts pantry inventory from cooked recipes with ratio support.
  - Emits `ConsumptionLog`.
- `DepletionPredictionService`
  - Predicts likely-low inventory using usage history.
- Staples support
  - `PantryItem.isStaple` and quantity `0` support for out-of-stock staples.

### Tier 2: Behavioral Intelligence

- `WasteAnalyticsService`
  - Aggregates `WasteEvent` into `WeeklyInsightReport`.
- `SubstitutionEngine`
  - Pantry-aware substitutions using structured substitution rules.
- `PantryHealthCalculator`
  - Computes `PantryHealthScore` with freshness/diversity penalties.

### Tier 3: Advanced Intelligence

- `HouseholdConstraintService`
  - Union/intersection helpers for multi-profile constraints.
- `ExpiringUseCase`
  - Ranks recipes by expiring-item utilization for “Use It Soon”.
- `FridgeVisionService`
  - Fridge scan abstraction with preview/confirmation UX integration.

## Setup

1. Create env file:

```bash
cp .env.example .env
```

2. Add API key to `.env`:

```env
OPENAI_API_KEY=...
OPENAI_MODEL=gpt-4o-mini
OPENAI_BASE_URL=https://api.openai.com/v1
```

3. Install dependencies and generate code:

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run tests:

```bash
flutter test
```

5. Run app:

```bash
flutter run
```

## AI Orchestration

`AIOrchestrator` routes specialized workflows:

- Receipt parsing
- Recipe generation with substitutions
- Weekly waste insight summarization

Prompt templates live in:
- `lib/features/intelligence/data/dtos/ai_prompt_templates.dart`

All workflows require strict JSON response objects and use retry-on-format-failure.

## AI Validation Pipeline

Smart Pantry now enforces production AI contracts in `lib/core/ai`:

- Schema assets:
  - `lib/core/ai/schemas/receipt_parsing_v1.json`
  - `lib/core/ai/schemas/recipe_generation_substitutions_v1.json`
  - `lib/core/ai/schemas/weekly_waste_insight_v1.json`
- Registry:
  - `AISchemaRegistry` defines strict schema version constants.
- Validation:
  - `AISchemaValidator` loads schema by `schemaVersion` and validates with `json_schema2`.
  - Rejects schema mismatch and additional properties via schema constraints.
- Parsing:
  - `AIResponseParser` decodes raw JSON, validates schema, enforces semantic checks, and normalizes precision.
  - Throws typed exceptions:
    - `SchemaValidationException`
    - `SemanticValidationException`
    - `AIParsingException`
- Mapping:
  - DTOs are mapped to domain entities through `AIDomainMappers`.
  - No raw JSON maps leak into domain services.
- Retry and recovery:
  - `AIOrchestrator` retries once with a correction prompt on parse/validation failure.
  - If retry fails, returns recoverable `AIParsingFailure` instead of crashing UI.

## Strict Prompt Enforcement Layer

Prompt construction is versioned and schema-driven in:
- `lib/core/ai/prompting/ai_prompt_template.dart`
- `lib/core/ai/prompting/prompt_registry.dart`
- `lib/core/ai/prompting/prompt_builder.dart`
- `lib/core/ai/prompting/strict_output_contract.dart`
- `lib/core/ai/prompting/system_instructions.dart`

Flow:
- `AIOrchestrator` maps workflow -> `schemaVersion`.
- `PromptBuilder` loads the exact schema asset, minifies it, and embeds it between:
  - `BEGIN_JSON_SCHEMA`
  - `END_JSON_SCHEMA`
- Every prompt appends a strict output contract:
  - single JSON object only
  - exact `schemaVersion`
  - no markdown/comments/explanations
  - no additional properties
- Repair retries use `buildRepairPrompt(...)` with:
  - original invalid output
  - validation error details
  - same schema contract

Inference safety settings (OpenAI provider):
- `temperature: 0.0`
- `top_p: 1.0`
- `response_format: json_object`
- explicit `max_tokens` by schema version

Versioning rule:
- `schemaVersion` changes require a new prompt template class.
- Existing template versions remain preserved for backward compatibility.

## Unified AI Orchestration

Final execution pipeline is implemented in:
- `lib/core/ai/orchestration/ai_orchestrator.dart`
- `lib/core/ai/orchestration/ai_request.dart`
- `lib/core/ai/orchestration/ai_result.dart`
- `lib/core/ai/orchestration/ai_error.dart`
- `lib/core/ai/orchestration/ai_provider.dart`
- `lib/core/ai/orchestration/ai_execution_config.dart`

Execution flow:
1. `AIRequest<T>` provides `schemaVersion`, typed input payload, and DTO -> domain mapping.
2. `AIOrchestrator.execute` builds strict prompt from `PromptRegistry`.
3. Provider executes with deterministic config (`temperature=0.0`, `top_p=1.0` equivalent, schema-sized `maxTokens`, JSON mode).
4. `AIResponseParser` performs JSON decode + schema + semantic validation.
5. On validation/parsing failure, orchestrator retries once with repair prompt.
6. If retry still fails, returns `AIFailure(ExhaustedRetryAIError)`.

UI safety contract:
- Orchestrator never throws uncaught exceptions.
- It always returns `AIResult<T>` (`AISuccess` or `AIFailure`).
- No raw JSON and no untyped maps are exposed to UI layers.

## Pantry UX Structure (Hybrid 3-Tab)

Pantry presentation is now organized under a focused 3-tab structure:
- `Inventory`: dense, grouped, high-scannability item list (primary workflow)
- `Scan`: input hub for receipt import and fridge scan entry points
- `Insights`: analytics and health summaries (read-only)

Entry point:
- `lib/features/pantry/presentation/screens/pantry_root_screen.dart`

Screens:
- `lib/features/pantry/presentation/screens/inventory_screen.dart`
- `lib/features/pantry/presentation/screens/scan_screen.dart`
- `lib/features/pantry/presentation/screens/insights_screen.dart`

Notes:
- Inventory no longer contains scan/insight dashboard clutter.
- Existing receipt/fridge scan flows are preserved and relocated to `Scan`.
- Existing intelligence summaries are preserved and relocated to `Insights`.

## Product Polish Pass

Recent UX refinement focused on clarity and perceived quality without changing business logic:
- Navigation: single app-level bottom navigation shell (Pantry/Recipes/Grocery/Settings) with Pantry sub-navigation as a top segmented control; no duplicate bottom bars.
- Inventory identity: added product subtitle and denser, faster-scannable rows.
- Inventory interactions: swipe-right edit, swipe-left remove, subtle haptic feedback, animated low-stock tint/status transitions.
- Insights polish: animated circular health indicator, trend arrow, and light fade-in metric cards.
- Scan polish: clearer hierarchy with large icons, live camera-ready status, and pressed-state interaction feedback.
- App entry: lightweight animated splash (`lib/core/presentation/splash_screen.dart`) with fast handoff to main UI.
- Camera integration: receipt import and fridge scan screens now support camera and gallery image picking.
- Branding visibility: Smart Pantry logo lockup is visible in the pantry shell (not only splash).
- Faster data entry: pantry add/edit now includes unit/category dropdowns with optional custom values.

## V3 Screens (Example Integrations)

- Pantry intelligence dashboard cards:
  - Pantry Health
  - Weekly Waste summary
  - Depletion signal card
- Pantry action entry points:
  - `ReceiptImportScreen`
  - `FridgeScanScreen`
  - `UseItSoonScreen`
- Recipe detail substitution indicators:
  - “Using X instead of Y”

## External API TODOs

- `ReceiptIngestionService.ingestFromImage`: integrate OCR pipeline.
- `FridgeVisionService.scanFridge`: integrate on-device vision and optional AI vision endpoint.

## Notes

- Generated files (`*.g.dart`, `*.freezed.dart`) are required; run `build_runner`.
- iOS/macOS local setup may require accepting Xcode licenses before running Flutter tooling.
