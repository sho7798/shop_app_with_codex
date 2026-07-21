# Shop App Foundation

## Summary

Build a Flutter shop app foundation using Riverpod, Dio, and go_router with feature-first foldering. The first pass will establish the app shell, routing, deep-link support for
mobile and web, and a clean data layer that can be wired to the API docs once they arrive.

## Key Changes

- Replace the starter counter app with a ProviderScope-based bootstrap and MaterialApp.router.
- Set up feature-first structure such as core/ plus features/ for auth, catalog, product detail, cart, checkout, orders, and profile.
- Add a shared Dio client layer with:
  - base API configuration
  - request/response interceptors
  - auth token handling
  - error mapping into app-friendly failures

- Add go_router navigation with:
  - typed route definitions
  - nested navigation for shell/tab flows if needed
  - deep-link aware routes for product detail, cart, checkout, and order screens

- Configure web + mobile deep-link entry points:
  - Android intent handling
  - iOS universal-link readiness
  - web path-based routing and refresh-safe navigation

- Define repository interfaces and DTO/mapping boundaries now, then plug in API endpoints after you share the docs.
- Add a small shared UI/theme layer so feature screens stay consistent while the backend is still undefined.

## Test Plan

- Verify app starts through MaterialApp.router without relying on the old starter home widget.
- Add route tests for direct navigation and deep-link entry routes.
- Add unit tests for Dio client setup, error translation, and repository contracts.
- Add widget tests for at least one feature screen and the router shell.
- Validate web refresh and deep-link behavior locally once routes are in place.

## Assumptions

- MVP scope is full shop flow, but the concrete feature set will be finalized after API docs arrive.
- Deep links must work on Android, iOS, and web.
- The backend contract is not known yet, so the data layer will start with abstractions and mocked/fake implementations where necessary.
