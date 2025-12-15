# Umart - Online Grocery Shop App 🛒🥦

**Umart** is a complete multi-platform online grocery shopping ecosystem built with **Flutter**. It consists of two distinct applications:
1.  **User App**: For customers to browse, order, and track groceries.
2.  **Admin App**: For store owners to manage products, orders, users, and inventory.

---

## 🚀 Features

### 👤 User App (Customer Interface)
*   **Authentication**: Secure login/signup using Email & Password (Firebase Auth).
*   **Smart Search**: Find products instantly by name or category.
*   **Product Browsing**: View products with detailed descriptions and images.
*   **Cart System**: Add items, adjust quantities, and view total costs.
*   **Secure Payments**: Integrated Stripe payment gateway for seamless transactions.
*   **Order Tracking**: Real-time updates on order status.
*   **Profile Management**: Manage delivery addresses and account details.
*   **Favorites**: Save key items for quick access.

### 🛠️ Admin App (Management Dashboard)
*   **Secure Login**: Restricted access for administrators.
*   **Dashboard**: Visual overview of sales performance, total orders, and active users.
*   **Product Details Management**:
    *   Add new products with images (using Image Picker & Firebase Storage).
    *   Edit existing product details (price, description, stock).
    *   Delete obsolete products.
*   **Order Management**: View all customer orders and update their status (e.g., Pending -> Shipped -> Delivered).
*   **Inventory Control**: Monitor stock levels in real-time.

---

## 🛠 Tech Stack

### Core Framework
*   **[Flutter](https://flutter.dev/) (SDK ^3.7.2)**: For building cross-platform native interfaces.
*   **Dart**: The programming language used.

### State Management
*   **[Provider](https://pub.dev/packages/provider) (^6.1.5)**: Used for efficient state management and data propagation across the app.

### Backend & Database (Firebase)
*   **Firebase Authentication**: For secure user logic.
*   **Cloud Firestore**: NoSQL database for flexible data storage (Users, Products, Orders).
*   **Firebase Storage**: For storing product images and user assets.
*   **Firebase Core**: Initialization and configuration.

### Key Plugins & Dependencies

#### User App
*   `flutter_stripe`: Payment processing.
*   `carousel_slider`: For home screen featured banners.
*   `animated_splash_screen`: Engaging app startup experience.
*   `lottie`: High-quality JSON animations.
*   `badges`: Notification and cart item counts.
*   `flutter_dotenv`: Secure environment variable management.
*   `mailer`: For sending email notifications.

#### Admin App
*   `image_picker`: Selecting images from gallery/camera for product uploads.
*   `file_picker`: For selecting web/desktop files.
*   `http`: For making external API requests (if applicable).

---

## 📂 Project Structure

The project is divided into two main directories:

### `user_app/`
*   `lib/models/`: Data models (Product, User, CartItem, etc.).
*   `lib/views/`: UI Screens (Home, Cart, Profile, etc.).
*   `lib/controllers/`: Logic for handling user actions.
*   `lib/providers/`: State management classes.
*   `lib/constants/`: App-wide constants (Validations, Colors).

### `admin_app/`
*   `lib/models/`: Data models corresponding to Firestore structure.
*   `lib/Views/`: Admin dashboard and management screens.
*   `lib/controllers/`: Business logic for admin operations.
*   `lib/admin_provider.dart`: Global state for admin features.

---

## 📋 Prerequisites

Before running the project, ensure you have the following installed:
1.  **Flutter SDK**: [Install Guide](https://docs.flutter.dev/get-started/install)
2.  **Git**: [Download](https://git-scm.com/downloads)
3.  **VS Code** or **Android Studio** with Flutter/Dart plugins.

---

## ⚙️ Installation & Setup Guide

### 1. Clone the Repository
```bash
git clone https://github.com/zafor-hridoy/Umart-Online-Grocery-shop-app-.git
cd Umart-Online-Grocery-shop-app-
```

### 2. Environment Configuration
**Important**: This project uses `.env` files for sensitive keys (Stripe, Firebase, etc.). You must create these files manually as they are git-ignored.

**For `user_app`:**
Create a file named `.env` in `user_app/`:
```env
STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key
STRIPE_SECRET_KEY=your_stripe_secret_key
# Add other keys as needed
```

**For `admin_app`:**
Create a file named `.env` in `admin_app/` if required by your implementation.

### 3. Run the User App
```bash
cd user_app
flutter pub get
flutter run
```

### 4. Run the Admin App
```bash
cd ../admin_app  # access from root or verify path
flutter pub get
flutter run
```

---

## 🧪 Troubleshooting

*   **CocoaPods Error (iOS)**:
    ```bash
    cd ios
    pod install
    cd ..
    ```
*   **Android Gradle Issues**: Ensure your `android/build.gradle` kotlin version matches the Flutter version requirements.
*   **Firebase Setup**: Ensure you have replaced `firebase_options.dart` with your own project's configuration if you are setting up a fresh backend.

---

## 🤝 Contribution

Contributions are welcome! Please fork the repo and submit a PR to the `main` branch.

---

**Developed by Zafor Hridoy**
