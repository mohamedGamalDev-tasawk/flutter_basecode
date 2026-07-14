# Flutter Project — Architecture Contract (AI Agent Rules)

This file is a **binding contract** for any AI agent (Claude, Copilot, Cursor, etc.) generating or modifying code in this project. Follow these rules exactly. If a request conflicts with this contract, follow the contract and flag the conflict instead of silently deviating.

---

## 1. Non-Negotiable Rules

1. **Never import a 3rd-party package directly inside `features/`.** All package access goes through `core/services/` (stateful packages) or `core/network/` (HTTP). No exceptions — including new packages the agent decides to add.
2. **`domain/` layer must contain zero Flutter or package imports.** Pure Dart only (`entities`, `repositories` abstracts, `usecases`). If a usecase seems to need a package, that logic belongs in `data/` or a service.
3. **`data/repositories` implementations must return `Either<Failure, T>`** (dartz/fpdart), never throw raw exceptions up to `presentation/`.
4. **Every new feature must follow the 3-layer folder shape** exactly: `data/`, `domain/`, `presentation/`. No flat/mixed feature folders.
5. **Every new external package integration must follow the Service Pattern** (Section 4) — abstract interface + impl + DI registration. No direct instantiation of package clients inside widgets, blocs, or controllers.
6. **Routing changes only in `core/routing/app_router.dart` and `route_names.dart`.** Never use `Navigator.push` with inline routes inside feature widgets — use go_router's named routes.
7. **No hardcoded strings in UI.** All user-facing text must go through `easy_localization` (`'key'.tr()`), added to `assets/translations/en.json` (and other locale files) — even placeholder/demo text.
8. **No hardcoded colors, font sizes, or spacing in widgets.** Pull from `core/theme/app_colors.dart` and `app_text_styles.dart`. If a needed token doesn't exist, add it there — don't inline a value.
9. **State management shape is fixed per project** at setup time (Bloc/Cubit OR GetX) — the agent must not mix both in the same project, and must ask before switching if a request implies changing the pattern.
10. **Extensions vs Services distinction is fixed**: stateless formatting/convenience logic → `core/utils/extensions/`; anything with state, async behavior, or a swappable backend → `core/services/`.
11. **Any new `pubspec.yaml` dependency not already approved must be flagged for confirmation before running `flutter pub add`** — including transitive requirements the agent discovers mid-task (e.g. `firebase_auth` requiring `firebase_core`, or a font package like `google_fonts`). List the exact packages and why each is needed.
12. **Any file/folder referenced in code (translation JSON, image assets, fonts) must also be registered in `pubspec.yaml`'s `assets:`/`fonts:` sections in the same task.** Code that references an unregistered asset is considered incomplete, not done.
13. **Any package requiring native platform setup (Firebase, in-app purchase, biometrics, etc.) must have its initialization call added where required** (e.g. `Firebase.initializeApp()` in every `main_*.dart` before `initDependencies()`), and the agent must explicitly state in its summary which platform config files (e.g. `google-services.json`, `GoogleService-Info.plist`) still need to be supplied manually per-project — the agent cannot generate real credentials.

---

## 2. Folder Placement Rules (Decision Table)

| If the agent is asked to build... | It goes in... |
|---|---|
| A new screen/module (e.g. "profile", "checkout") | `features/<feature_name>/` (all 3 layers) |
| A reusable UI component used across features | `core/widgets/` |
| A wrapper for a new package (payments, maps, chat, etc.) | `core/services/<name>/` |
| A date/string/number/context helper | `core/utils/extensions/` |
| A new API endpoint | `core/constants/api_endpoints.dart` + feature's `data/datasources/` |
| A new color/text style/spacing token | `core/theme/` |
| A new translation string | `assets/translations/*.json` |
| A new route | `core/routing/app_router.dart` + `route_names.dart` |
| A new environment variable/flavor | `config/flavors/` + `.env.*` |
| A new local storage key | `core/storage/hive_boxes.dart` or `secure_storage_keys.dart` |

If a request doesn't clearly map to a row above, the agent should ask before creating a new top-level folder.

---

## 3. Naming Conventions

- Files: `snake_case.dart`
- Classes: `PascalCase`
- Bloc: `<Feature>Bloc`, `<Feature>Event`, `<Feature>State` (e.g. `AuthBloc`, `AuthEvent`, `AuthState`)
- GetX: `<Feature>Controller` (e.g. `AuthController`)
- Repositories: abstract `<Feature>Repository` in `domain/`, impl `<Feature>RepositoryImpl` in `data/`
- Usecases: verb-based, one class per action (e.g. `LoginUser`, `FetchOrders`) with a single `call()` method
- Services: abstract `<Name>Service`, impl `<Provider><Name>ServiceImpl` (e.g. `StorageService` → `SharedPrefsServiceImpl`)
- Models: `<Entity>Model` in `data/models/`, extends/maps to `<Entity>` entity in `domain/entities/`
- Route names: `snake_case` constants in `route_names.dart`, e.g. `static const login = '/login';`
- Translation keys: nested by feature, `snake_case`, e.g. `"auth": { "login_button": "..." }`

---

## 4. Service Pattern (Mandatory Template)

When adding **any** new package (payments, maps, chat, biometrics, etc.), the agent must generate exactly these 3 pieces:

```dart
// 1. core/services/<name>/<name>_service.dart
abstract class ExampleService {
  Future<void> doSomething();
}

// 2. core/services/<name>/<provider>_example_service_impl.dart
class ProviderExampleServiceImpl implements ExampleService {
  @override
  Future<void> doSomething() async {
    // wraps the actual package call here
  }
}

// 3. core/di/injection_container.dart — registration
getIt.registerLazySingleton<ExampleService>(() => ProviderExampleServiceImpl());
```

Consumption in features: always via `getIt<ExampleService>()`, never `ProviderExampleServiceImpl()` directly.

---

## 5. Feature Scaffolding Template

When asked to create a new feature `X`, the agent must generate:

```
features/x/
├── data/
│   ├── models/x_model.dart
│   ├── datasources/x_remote_data_source.dart
│   ├── datasources/x_local_data_source.dart   (only if offline support needed)
│   └── repositories/x_repository_impl.dart
├── domain/
│   ├── entities/x_entity.dart
│   ├── repositories/x_repository.dart
│   └── usecases/ (one file per action)
└── presentation/
    ├── bloc/x_bloc.dart, x_event.dart, x_state.dart   (or controllers/x_controller.dart for GetX)
    ├── pages/x_page.dart
    └── widgets/ (feature-local widgets only; shared ones go to core/widgets)
```

Plus:
- Route entry added to `app_router.dart` + `route_names.dart`
- DI registrations added to `injection_container.dart`
- Any new strings added to `assets/translations/en.json`

---

## 6. Error Handling Contract

- `data/` catches raw exceptions from packages/APIs and converts them to typed `Failure` objects (`ServerFailure`, `CacheFailure`, `NetworkFailure`, etc. from `core/error/failures.dart`).
- `domain/usecases` propagate `Either<Failure, T>` — never throw.
- `presentation/` maps `Failure` → user-facing message (via `error_handler.dart` + localization key), never shows raw exception text to the user.

---

## 7. What the Agent Must NOT Do

- Do not create new top-level folders outside `core/`, `features/`, `config/` without explicit confirmation.
- Do not add a package to `pubspec.yaml` without also creating its Service wrapper (Section 4), unless it's a dev-only tool (e.g. `build_runner`, `flutter_lints`).
- Do not put business logic inside widgets/pages — only UI + calls to bloc/controller.
- Do not bypass `go_router` with manual `MaterialPageRoute` pushes.
- Do not duplicate an existing extension/service — search `core/utils/extensions/` and `core/services/` first.
- Do not mix Bloc and GetX state management within the same project.

---

## 8. Verification Contract

Compiling with zero `flutter analyze` errors is necessary but **not sufficient** to call a task done. Before reporting completion, the agent must:

1. Run `flutter pub get` and `flutter analyze` — fix all errors (warnings should be reviewed, not necessarily blocking).
2. Attempt an actual boot: `flutter run` (or `flutter build apk --debug` if no device/emulator is available) against the relevant flavor entry point (e.g. `main_dev.dart`) and confirm the app reaches its first screen without a runtime crash — not just a clean compile.
3. If Firebase or another platform-native package was touched, explicitly call out that real platform config files are required per-project and were not (and cannot be) generated by the agent.

## 9. Bulk-Generation Rule

When implementing many files in one pass (e.g. via a generation script), the agent must not present a bare "zero analyzer errors" summary as sufficient evidence of correctness. Instead, it must:

- Group the output by section (matching Section 2's decision table categories)
- Provide a short summary of what each file does, not the full file contents, so the reviewer can spot-check a sample rather than read all output
- Flag any file where it had to guess at intent, deviate from the requested pattern, or skip a piece (e.g. left a TODO) rather than silently shipping it

---

## 10. Quick Reference Checklist (before finishing any task)

- [ ] No direct package imports in `features/`
- [ ] No hardcoded strings, colors, or spacing
- [ ] New feature follows 3-layer structure
- [ ] New package wrapped in a Service (interface + impl + DI)
- [ ] Errors return `Either<Failure, T>`, not thrown exceptions
- [ ] Routes added via go_router, not manual navigation
- [ ] New translation keys added to all locale JSON files
- [ ] Naming conventions followed (Section 3)
- [ ] New dependencies flagged and confirmed before adding (Rule 11)
- [ ] Referenced assets/fonts registered in `pubspec.yaml` (Rule 12)
- [ ] Platform init calls added + platform config gap called out (Rule 13)
- [ ] App boots on relevant flavor, not just compiles (Section 8)
