import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

// Background message handler must be a top-level function
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Important: initialize Firebase in background isolate
  await Firebase.initializeApp();
  final notification = message.notification;
  final title = notification?.title ?? '';
  final body = notification?.body ?? '';

  log('[background] Message received: title=$title body=$body');

  await NotificationService.saveMessageToFirestore(title, body);
}

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  // Call this early in app startup
  static Future<void> init() async {
    // Ensure firebase is initialized before using messaging
    await Firebase.initializeApp();

    // Register background handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Request permissions
    await _requestPermission();

    // Get FCM token
    final token = await _messaging.getToken();
    log('FCM Token: $token');

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      log('[onMessage] Received message: ${message.messageId}');
      final title = message.notification?.title ?? '';
      final body = message.notification?.body ?? '';
      await saveMessageToFirestore(title, body);
    });

    // When app is opened from a notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      log('[onMessageOpenedApp] Message clicked: ${message.messageId}');
      final title = message.notification?.title ?? '';
      final body = message.notification?.body ?? '';
      await saveMessageToFirestore(title, body);
    });

    // Optionally handle initialMessage (app opened from terminated state)
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      final title = initialMessage.notification?.title ?? '';
      final body = initialMessage.notification?.body ?? '';
      await saveMessageToFirestore(title, body);
    }
  }

  static Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    log('User granted permission: ${settings.authorizationStatus}');
  }

  // Save message to Firestore as specified
  static Future<void> saveMessageToFirestore(String title, String body) async {
    try {
      await FirebaseFirestore.instance.collection('notifications').add({
        'title': title,
        'body': body,
        // Storing client timestamp as requested
        'timestamp': Timestamp.fromDate(DateTime.now()),
      });
      log('Saved notification to Firestore: title=$title');
    } catch (e, st) {
      log('Error saving to Firestore: $e', error: e, stackTrace: st);
    }
  }

  // Delete a single notification by doc id
  static Future<void> deleteNotification(String docId) async {
    await FirebaseFirestore.instance
        .collection('notifications')
        .doc(docId)
        .delete();
  }

  // Clear all notifications
  static Future<void> clearAllNotifications() async {
    final snaps = await FirebaseFirestore.instance
        .collection('notifications')
        .get();
    final batch = FirebaseFirestore.instance.batch();
    for (final doc in snaps.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
