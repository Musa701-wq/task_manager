import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationMessage {
  final String id;
  final String? title;
  final String? body;
  final Map<String, dynamic>? data;
  final DateTime timestamp;

  NotificationMessage({
    required this.id,
    this.title,
    this.body,
    this.data,
    required this.timestamp,
  });

  factory NotificationMessage.fromRemoteMessage(RemoteMessage msg) {
    return NotificationMessage(
      id: msg.messageId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: msg.notification?.title,
      body: msg.notification?.body,
      data: msg.data.isNotEmpty ? Map<String, dynamic>.from(msg.data) : null,
      timestamp: DateTime.now(),
    );
  }
}
