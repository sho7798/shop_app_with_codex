# Project Architecture

## Overview
This project is a Flutter shop app built with:
- `Riverpod` for state management
- `go_router` for routing and deep links
- `dio` for REST API access
- feature-first folder organization

The current codebase is a working foundation with a mocked catalog and local app state. The API contract has not been integrated yet, so the data layer is intentionally abstracted to make the backend swap-in straightforward.

## Folder Structure

### `lib/src/core`
Shared app infrastructure:
- `config/` for environment-driven settings such as API base URL
- `network/` for Dio client setup and API error mapping
- `router/` for app-wide route definitions and redirects
- `theme/` for shared Material 3 theme configuration
- `di.dart` for Riverpod providers that wire shared services together

### `lib/src/features`
Feature-first modules, each with its own domain, data, and presentation code:
- `auth/` for login/session state
- `catalog/` for product browsing and product detail
- `cart/` for cart state and item management
- `checkout/` for checkout flow
- `orders/` for placed order history
- `profile/` for profile and sign-out actions
- `shell/` for the bottom navigation shell

## State Management

Riverpod is used for:
- app-level providers such as config, Dio, API client, and router
- feature controllers for auth, catalog, cart, and orders
- asynchronous state for product fetching

Current implementation choices:
- `Notifier` for synchronous mutable state like auth, cart, and orders
- `AsyncNotifier` and `FutureProvider.family` for product loading
- provider-backed dependency injection instead of service locators

## Networking

The networking layer is centered around a reusable `ApiClient` wrapper on top of Dio.

Planned responsibilities:
- apply base URL, headers, and timeouts
- map Dio failures into app-level exceptions
- keep request logic separate from UI and state logic

At the moment, the network layer is prepared but not connected to a real backend. `MockProductRepository` is used until the API docs are supplied.

## Routing and Deep Links

Routing is handled by `go_router` with:
- a login route
- a shell route for the main app tabs
- nested routes for product detail and checkout
- redirects for unauthenticated access
- path-based web routing

Deep-link support is prepared for:
- Android custom scheme
- iOS URL scheme
- web URL paths

The current app still uses a simple in-app auth gate and mock data, but the route structure is already suitable for direct product and checkout URLs.

## Current Data Flow

1. `main.dart` boots `ProviderScope`.
2. `ShopApp` builds `MaterialApp.router`.
3. `go_router` reads auth state and decides whether to redirect.
4. Catalog and product detail screens read from product providers.
5. Cart and order actions update local Riverpod state.
6. Checkout creates an order and clears the cart.

## Integration Points For Future API Docs

When the API docs arrive, these parts should be swapped from mock/local logic to backend-backed implementations:
- product repository
- auth session/login flow
- cart sync if the backend owns cart persistence
- order submission and order history

Keep the feature interfaces stable where possible so the UI and routing layers do not need to change much.
