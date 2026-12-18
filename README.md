# Style Shop

Style Shop is a responsive Flutter shopping app for browsing clothing and accessories. It uses the [Fake Store API](https://fakestoreapi.com/products) for product data.

## Features

- Browse products in a responsive two-column grid.
- Search by product name, category, or description.
- View product images, descriptions, prices, and ratings.
- Add products to the cart and adjust item quantities across screens.
- Review cart items and subtotal.
- Complete a checkout with validated customer and delivery details.
- Use the device's current location to fill in a delivery address.
- View a mock order confirmation. No payment is collected.
- Use a branded welcome flow, app icon, and native splash screen.

## Tech stack

- Flutter and Dart
- GetX for navigation and state management
- `http` for REST API requests
- `geolocator` and `geocoding` for location-based address entry

## Run the app

1. Install Flutter and configure an Android or iOS device/emulator.
2. Fetch packages:

   ```sh
   flutter pub get
   ```

3. Start the app:

   ```sh
   flutter run
   ```

Location access is requested at startup. If permission is declined, the app remains usable; the delivery address can be entered manually at checkout.

## Project structure

```text
lib/
├── config/          # App configuration
├── controllers/     # GetX controllers
├── data/            # API errors and network services
├── models/          # Product and shared data models
├── repository/      # Product API repository
├── res/             # Colors, routes, styles, and constants
├── services/        # Device location services
├── utils/           # Shared utility functions
├── view/            # Welcome, catalog, details, cart, checkout screens
└── widgets/         # Shared UI components
```

## Notes

- Product data comes from Fake Store API; cart contents are kept in memory while the app is running.
- Checkout is a local demo flow and does not submit an order to a server or process payment.
- Current-location address lookup uses the platform's geocoding service and requires location permission and device location services.
