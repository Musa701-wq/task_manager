import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:task_manager_app/models/push_notification.dart';
import 'package:task_manager_app/services/local_notification_services.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationMessage> _messages = [];

  @override
  void initState() {
    super.initState();

    // Foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (!mounted) return;

      setState(() {
        _messages.add(NotificationMessage.fromRemoteMessage(message));
      });

      NotificationService.showNotification(
        id: message.hashCode,
        title: message.notification?.title ?? "No Title",
        body: message.notification?.body ?? "No Body",
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (!mounted) return;

      setState(() {
        _messages.add(NotificationMessage.fromRemoteMessage(message));
      });
    });

    FirebaseMessaging.instance.getInitialMessage().then((
      RemoteMessage? message,
    ) {
      if (message != null) {
        if (!mounted) return;

        setState(() {
          _messages.add(NotificationMessage.fromRemoteMessage(message));
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firebase Messages"),
        backgroundColor: Colors.blueAccent,
      ),
      body: _messages.isEmpty
          ? const Center(child: Text("No messages yet"))
          : ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(msg.title ?? "No Title"),
                    subtitle: Text(msg.body ?? "No Body"),
                    trailing: Text(
                      "${msg.timestamp.hour}:${msg.timestamp.minute}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
