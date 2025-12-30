# Firebase setup (what you must do before running the app)

Follow these steps (beginner-friendly):

1. Create a Firebase project (https://console.firebase.google.com/).
2. Add an Android app to the project:
   - Use the Android package name from `android/app/build.gradle.kts` (by default `com.example.module`) or set your own.
   - Download `google-services.json` and put it into `android/app/`.
   - In your project-level Gradle, make sure the Google Services plugin is available. Depending on your Gradle setup you may need to add the plugin or classpath. See FlutterFire docs if needed: https://firebase.flutter.dev/docs/installation/android
3. Add an iOS app to the Firebase project (optional if you plan to run on iOS):
   - Download `GoogleService-Info.plist` and add it to `ios/Runner` in Xcode.
   - Enable push notifications and the correct entitlements in Xcode, and upload APNs auth key or certificates to Firebase.

4. Enable Cloud Firestore in the Firebase console (mode: test to start) and create a `notifications` collection (not mandatory; the app will create documents automatically).

5. Run:

   flutter pub get

6. Build & run the app on a device or emulator. Check logs; you should see `FCM Token:` printed in the console when the app starts.

7. To test notifications:
   - Use the Firebase Console ► Cloud Messaging ► Send test message to your device token.
   - Or use a request with `curl` to FCM using server key.

Important notes:
- This project stores `timestamp` with the device's clock using `DateTime.now()` as requested; for production consider `FieldValue.serverTimestamp()`.
- For iOS, you must grant push notification capabilities and set up APNs credentials in Firebase.
- If you get build errors related to Google Services plugin, consult the FlutterFire docs: https://firebase.flutter.dev
