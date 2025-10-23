import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  FirebaseMessaging? _firebaseMessaging;

  NotificationService() {
    if (!kIsWeb) {
      try {
        _firebaseMessaging = FirebaseMessaging.instance;
      } catch (e) {
        debugPrint('Firebase Messaging not available: $e');
        _firebaseMessaging = null;
      }
    }
  }

  Future<void> initialize() async {
    if (kIsWeb || _firebaseMessaging == null) {
      debugPrint('FCM은 웹에서 지원되지 않거나 Firebase가 초기화되지 않았습니다.');
      return;
    }

    try {
      // Request permission
      NotificationSettings settings =
          await _firebaseMessaging!.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted permission');

        // Get FCM token
        final token = await _firebaseMessaging!.getToken();
        debugPrint('FCM Token: $token');

        // Listen for foreground messages
        FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

        // Listen for when user taps on notification
        FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
      } else {
        debugPrint('User declined or has not accepted permission');
      }
    } catch (e) {
      debugPrint('Firebase Messaging initialization failed: $e');
    }
  }

  Future<String?> getToken() async {
    if (kIsWeb || _firebaseMessaging == null) return null;
    try {
      return await _firebaseMessaging!.getToken();
    } catch (e) {
      debugPrint('Failed to get FCM token: $e');
      return null;
    }
  }

  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Got a message whilst in the foreground!');
    debugPrint('Message data: ${message.data}');

    if (message.notification != null) {
      debugPrint(
          'Message also contained a notification: ${message.notification}');
    }
  }

  void _handleNotificationTap(RemoteMessage message) {
    debugPrint('Message clicked! ${message.data}');
    // Navigate to detail screen if airdrop_id is provided
    if (message.data.containsKey('airdrop_id')) {
      // TODO: Navigate to detail screen
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    if (kIsWeb || _firebaseMessaging == null) return;
    try {
      await _firebaseMessaging!.subscribeToTopic(topic);
    } catch (e) {
      debugPrint('Failed to subscribe to topic: $e');
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    if (kIsWeb || _firebaseMessaging == null) return;
    try {
      await _firebaseMessaging!.unsubscribeFromTopic(topic);
    } catch (e) {
      debugPrint('Failed to unsubscribe from topic: $e');
    }
  }
}
