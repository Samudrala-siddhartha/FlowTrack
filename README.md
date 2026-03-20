# FlowTrack - MVP Android App

Auto-track UPI expenses via SMS.

## Setup Instructions

1. **Prerequisites**:
   - Flutter SDK installed.
   - Android Studio / VS Code with Flutter extensions.
   - An Android device or emulator.

2. **Installation**:
   ```bash
   # Clone or copy the files into a new flutter project
   flutter create flow_track
   # Copy the provided lib/, android/, and pubspec.yaml into the project
   ```

3. **Get Dependencies**:
   ```bash
   flutter pub get
   ```

4. **Generate Hive Adapters** (Optional, as .g.dart is provided):
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

5. **Run the App**:
   ```bash
   flutter run
   ```

## Features
- **SMS Tracking**: Automatically reads transaction SMS.
- **Local Storage**: Uses Hive for fast, offline data management.
- **Privacy**: No data leaves the device.
- **Insights**: View daily spending and recent transactions.

## Permissions
- **READ_SMS**: Required to parse transaction messages.
