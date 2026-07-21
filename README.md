# Shop App With Codex

A Flutter storefront demo — product catalog, cart, checkout, orders, and profile with auth guard.

## Screenshots

|                                                                  |                                                                  |                                                                  |
| :--------------------------------------------------------------: | :--------------------------------------------------------------: | :--------------------------------------------------------------: |
| <img src="assets/screenshots/shop.png" width="240" alt="Shop"/>  | <img src="assets/screenshots/cart.png" width="240" alt="Cart"/>  | <img src="assets/screenshots/order.png" width="240" alt="Orders"/> |
| <img src="assets/screenshots/profile.png" width="240" alt="Profile"/> |                                                                  |                                                                  |

## Features

- **Catalog** — product grid with search and pull-to-refresh
- **Product detail** — image, description, price, add-to-cart
- **Cart** — quantity controls, subtotal, proceed to checkout
- **Checkout** — order summary, shipping, place order
- **Orders** — order history with item breakdown
- **Profile / Auth** — sign in/out, email display, route protection
- **Bottom navigation** — `StatefulShellRoute` preserves tab state

## Tech Stack

| Layer     | Choice                         |
| --------- | ------------------------------ |
| Framework | Flutter (Material 3)           |
| State     | Riverpod                       |
| Routing   | GoRouter (declarative + guard) |
| HTTP      | Dio (configured, ready)        |
| Data      | In-memory mock repositories    |

## Getting Started

```bash
flutter pub get
flutter run
```

For web:

```bash
flutter run -d chrome
```

## Configuration

```bash
flutter run --dart-define=API_BASE_URL=https://your-api.example.com
```

Defaults to `https://api.example.com`.

## Project Structure

```
lib/
  main.dart                          # App entry point
  src/
    app.dart                         # MaterialApp widget & theme
    core/
      config/                        # AppConfig (env vars)
      di.dart                        # Provider wiring (Dio, ApiClient, repos)
      network/                       # ApiClient wrapper
      router/app_router.dart         # GoRouter with auth redirect
      theme/app_theme.dart           # Material 3 theme (teal seed)
    features/
      auth/                          # AuthState model + AuthController
      cart/                          # CartItem model + CartController + CartPage
      catalog/                       # Product model + repo + CatalogPage + DetailPage
      checkout/                      # CheckoutPage
      orders/                        # OrderSummary model + OrdersController + OrdersPage
      profile/                       # LoginPage, ProfilePage
      shell/                         # AppShell (Scaffold + NavigationBar)
```

## Useful Commands

| Command             | Description       |
| ------------------- | ----------------- |
| `flutter analyze`   | Static analysis   |
| `flutter test`      | Run tests         |
| `flutter run`       | Run app           |
| `flutter build apk` | Build Android APK |
| `flutter build web` | Build web release |
