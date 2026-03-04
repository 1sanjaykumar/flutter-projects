# MediDash - On-Demand Pharmacy Delivery App

MediDash is a Flutter-based mobile application designed to bridge the gap between users and local pharmacies. It features a prescription upload system with a real-time verification timer and an order broadcasting system that simulates nearby shops picking up requests.

## Features
- **Splash Screen**: Professional animated entry.
- **Order Broadcast Logic**: Simulates sending orders to multiple nearby pharmacies and receiving an acceptance within 3-7 seconds.
- **60-Second Timer**: A countdown mechanism for prescription verification.
- **Provider State Management**: Clean and scalable state handling using the `provider` package.
- **Modern UI**: Clean, light-themed Material 3 design with Google Fonts.

## Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.0.0 or higher)
- [Dart SDK](https://dart.dev/get-started/sdk)
- A mobile emulator or physical device for testing.

## Installation & Setup

1. **Clone the project** or create a new directory and copy the files.
2. **Install dependencies**:
    flutter pub get

3. **Check for errors**:
    flutter analyze

4. **Run the application**:
    flutter run

## Project Structure
- `lib/main.dart`: Entry point and route definitions.
- `lib/providers/`: Contains `OrderProvider` (broadcast logic) and `PrescriptionProvider` (timer logic).
- `lib/screens/`: Contains UI for Splash, Login, and the Main Dashboard.

## Usage
- **Login**: Use any 10-digit number to bypass the simulation login.
- **Quick Order**: Click the FAB (Floating Action Button) to start the "Broadcasting" simulation. Wait for a pharmacy to "accept" your order.
- **Upload Prescription**: Click the blue "Upload Prescription" card to trigger the 60-second verification countdown.

## Troubleshooting
- **Images not showing**: The app uses Icons as fallbacks for the logo. Ensure internet access for Google Fonts.
- **State not updating**: The app relies heavily on `Consumer` or `Provider.of`. Ensure you don't remove `notifyListeners()` from the providers.
