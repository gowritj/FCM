# Testing notifications (quick guide)

1. Run the app on a real device (recommended) or emulator with Google Play services.
2. Watch the console logs for `FCM Token:` — copy that token.
3. In Firebase Console → Cloud Messaging → Send your first message:
   - Target: `Single device` and paste the token
   - Title / Body: add sample text
4. Send message. Observe:
   - If app is in foreground: you should see logs and the notification saved to Firestore immediately.
   - If app is background or terminated and you tap on notification: the message will be saved to Firestore and the app will also write it when opened.

Alternative (server) test with curl:

curl -X POST -H "Authorization: key=YOUR_SERVER_KEY" -H "Content-Type: application/json" \
  -d '{"to":"FCM_TOKEN","notification":{"title":"Hi","body":"Test"}}' \
  https://fcm.googleapis.com/fcm/send

Replace `YOUR_SERVER_KEY` with the Server Key from Firebase Project Settings → Cloud Messaging.

Notes:
- The app stores messages under collection `notifications` with fields `title`, `body`, and `timestamp`.
- For quick testing of Firestore read/write, set Firestore rules to test mode, but use secure rules for production.
