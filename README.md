# ShivOnlineService — Flutter App UI

Pure Veg & Satvik food delivery app for Gandhinagar — UI phase (no backend yet).

This is the mobile companion of https://pranshtraining.online/ with a
**Premium Glossy Satvik** theme: saffron-orange gradients (#FF7A18 → #EA580C),
cream background, glassmorphism surfaces, glossy buttons and soft shadows.

## Run it

```bash
flutter pub get
flutter run                # Android / iOS / Windows emulator or device
flutter run -d chrome      # quickest preview in the browser
```

## Flow

Splash → Onboarding (3 slides) → Location (fake map + saved addresses) →
Main app with 4 tabs: **Home, Search, Orders, Profile**

- Home: glass header, search, offer carousel, 8 specialty categories,
  filter chips, kitchen cards (8 mock Gandhinagar kitchens)
- Kitchen detail: banner, info card, menu section chips, dish rows with ADD/stepper
- Dish sheet: Jain/Satvik/less-spicy customisation toggles + note
- Cart: quantity steppers, coupon `WELCOME50` (₹50 off ₹299+), bill with GST
- Checkout (UI only) → Order tracking with timeline, rider card & OTP
- Auth: Login, Register, Forgot Password, OTP verify
- Profile: addresses, notifications, language (EN / ગુજ / हिं), policies,
  partner gates (Kitchen / Delivery / Admin), sign out
- Info: Contact & Support, Privacy, Terms, Refund, Delivery policies

## Structure

```
lib/
  main.dart                 entry point
  theme/app_theme.dart      glossy colors, gradients, text styles, shadows
  data/mock_data.dart       categories, kitchens, dishes, orders (mock)
  state/cart_state.dart     tiny ChangeNotifier cart (swap for Provider later)
  widgets/
    common_widgets.dart     GlossyButton, chips, fields, empty states, shimmer
    cards.dart              KitchenCard, DishRow, AddStepper, dish sheet
    fake_map.dart           stylised map painter (Mapbox wired later)
  screens/
    splash_onboarding.dart  splash + onboarding
    location_screen.dart    delivery location picker
    home_screen.dart        home tab
    search_screen.dart      search tab
    category_screen.dart    specialty listing
    kitchen_detail_screen.dart
    cart_checkout_screens.dart  cart, checkout, tracking
    orders_profile_screens.dart orders tab + profile tab
    auth_screens.dart       login / register / forgot / OTP
    info_screens.dart       contact, policies, notifications, partner gates
    main_shell.dart         glass bottom nav + floating cart bar
assets/images/              food photos taken from the live website
```

## Next phase (after UI approval)

1. Connect real API (`api.pranshtraining.online`) — replace `mock_data.dart`
   calls with repository/API services, keep the same model classes.
2. Real Mapbox map in location + tracking screens.
3. Auth with real backend tokens, cart persistence, live order status.
4. Dark mode (theme already token-based in `app_theme.dart`).
