# ShopHub - Flutter E-Commerce App

A complete, modern, and feature-rich Flutter E-Commerce Application with beautiful UI and smooth animations.

## 🎯 Features

### Authentication
- ✅ Splash Screen with animations
- ✅ Onboarding screens
- ✅ Login with validation
- ✅ Sign Up with password confirmation
- ✅ Forgot Password flow
- ✅ Social login options

### Shopping Features
- ✅ Home screen with categories and featured products
- ✅ Product listing with search and filters
- ✅ Product details with image gallery
- ✅ Add to cart functionality
- ✅ Wishlist/Favorites
- ✅ Shopping cart with quantity management
- ✅ Checkout with multi-step form
- ✅ Order confirmation

### User Account
- ✅ User profile
- ✅ Order history with tracking
- ✅ Notifications
- ✅ Settings
- ✅ Help & Support
- ✅ Privacy Policy

## 📁 Project Structure

```
lib/
├── config/
│   ├── app_colors.dart       # Color palette
│   └── app_theme.dart        # Theme configuration
├── models/
│   ├── cart_item.dart        # Cart item model
│   ├── order.dart            # Order model
│   ├── product.dart          # Product model
│   └── user.dart             # User model
├── screens/
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── forgot_password_screen.dart
│   ├── help_center_screen.dart
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── notifications_screen.dart
│   ├── onboarding_screen.dart
│   ├── order_confirmation_screen.dart
│   ├── orders_screen.dart
│   ├── privacy_policy_screen.dart
│   ├── product_details_screen.dart
│   ├── products_screen.dart
│   ├── profile_screen.dart
│   ├── settings_screen.dart
│   ├── signup_screen.dart
│   ├── splash_screen.dart
│   └── wishlist_screen.dart
├── widgets/
│   ├── category_card.dart    # Category selector widget
│   ├── custom_button.dart    # Reusable button widget
│   ├── custom_search_bar.dart # Search with filter
│   └── product_card.dart     # Product display card
└── main.dart                 # App entry point
```

## 🎨 Color Scheme

- **Primary Color**: #6C5CE7 (Purple)
- **Secondary Color**: #00B894 (Green)
- **Success Color**: #00B894 (Green)
- **Error Color**: #FF7675 (Red)
- **Warning Color**: #FFBE21 (Yellow)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (latest version)
- Dart SDK
- An IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. Clone the repository:
```bash
cd project_ecommerce
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📱 App Navigation Flow

```
Splash Screen
    ↓
Onboarding Screens
    ↓
Login/Signup
    ↓
Home (Bottom Navigation)
├── Home Screen
├── Wishlist
├── Cart
└── Profile

Product Details → Cart → Checkout → Order Confirmation
Profile → Orders, Settings, Help, Privacy Policy
```

## 🎯 Key Screens

### Splash Screen
- Animated logo and app name
- Auto-navigation after 3 seconds

### Onboarding
- 4 beautiful onboarding slides
- Skip and Next buttons
- Smooth page transitions

### Authentication
- Login with email/password
- Sign up with confirmation
- Forgot password recovery
- Social login options

### Home Screen
- Banner/promotional ads
- Product categories
- Search and filter functionality
- Featured products grid
- Notification badge

### Product Details
- Image gallery with thumbnails
- Product information and reviews
- Size and color selection
- Quantity selector
- Add to cart and Buy now options

### Shopping Cart
- Product list with images
- Quantity adjustment
- Price breakdown (subtotal, tax, shipping)
- Proceed to checkout

### Checkout
- 3-step checkout process
  1. Shipping address
  2. Shipping method selection
  3. Payment method selection
- Order summary

### Orders
- Order history with status
- Order details and tracking
- Expandable order items

### Profile
- User information
- Quick access to Orders, Wishlist, Settings
- Logout option

## 🎨 Customization

### Change App Name
Edit `pubspec.yaml` and update the app name.

### Change Colors
Modify `lib/config/app_colors.dart` to customize colors.

### Change Theme
Modify `lib/config/app_theme.dart` for typography and component styling.

### Add Real Data
Replace sample data in models (Product.sampleProducts, etc.) with API calls.

## 📝 Dependencies

The app uses only Flutter's built-in widgets:
- flutter/material.dart
- flutter/cupertino.dart (for iOS-style components if needed)

No external dependencies required for this UI template!

## 🔄 Future Enhancements

- [ ] Backend API integration
- [ ] Real payment gateway integration
- [ ] User authentication with Firebase
- [ ] Push notifications
- [ ] Reviews and ratings
- [ ] Order tracking with real-time updates
- [ ] Multiple language support
- [ ] Offline shopping cart
- [ ] Product recommendations
- [ ] Coupon and voucher system

## 📄 License

This project is open source and available for educational purposes.

## 👨‍💻 Author

Created with ❤️ by GitHub Copilot

## 🤝 Contributing

Feel free to fork this project and submit pull requests for improvements.

---

**Built with Flutter** ⚡
**Version**: 1.0.0
**Last Updated**: March 2, 2026
