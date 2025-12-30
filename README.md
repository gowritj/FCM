# module

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

---

## FCM + Firestore Demo

This workspace contains a small demo of receiving Firebase Cloud Messages and storing them in Cloud Firestore.

How it works:
- When a push notification arrives (foreground, background, or when tapping the notification), the app saves a document into the `notifications` collection in Firestore with fields `title`, `body`, `timestamp`.
- Open the app and tap "View Notifications" to see messages fetched from Firestore.

See `FIREBASE_SETUP.md` for steps to register your Android/iOS app with Firebase and add config files.

