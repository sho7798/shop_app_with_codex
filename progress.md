# Development Progress

## 2026-07-21

### Added
- Replaced the default Flutter counter scaffold with a Riverpod-based app bootstrap.
- Switched the app to `MaterialApp.router` with `go_router`.
- Added feature-first structure under `lib/src/features`.
- Added shared core layers for config, networking, routing, and theme.
- Added `dio`, `flutter_riverpod`, and `go_router` to the app dependencies.
- Added a mock catalog repository so the app works before API integration.
- Implemented catalog browsing, product detail, cart, checkout, orders, login, and profile screens.
- Added redirect-based auth gating and router refresh handling.
- Added deep-link-friendly routing for mobile and web.
- Added Android and iOS custom URL scheme support.
- Updated the web entry point metadata and title.
- Replaced the starter widget test with a startup smoke test for the new app shell.

### Verified
- `flutter analyze` passes.
- `flutter test --platform chrome` passes.

### Current Limitations
- Product data is still mocked.
- Auth is local-only and not connected to a backend session.
- Checkout currently creates a local order record only.
- The default `flutter test` runner in this environment is blocked because the Flutter SDK cache is missing the `flutter_tester` binary.

### Next Work
- Integrate the API docs into the repository layer and replace mock product data.
- Replace the local auth flow with real login and token/session handling.
- Add request and response DTOs once the backend contract is known.
- Add tests for router redirects, product detail deep links, and checkout/order behavior.
