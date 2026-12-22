import 'package:antinote_app/data/data.dart';
import 'package:antinote_app/ui/entrypoints/login.dart';
import 'package:antinote_app/ui/entrypoints/main.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
void main() => mainEntrypoint();

@pragma('vm:entry-point')
void loginMain() => loginEntrypoint();

@pragma('vm:entry-point')
Future<void> backgroundMain() => backgroundEntrypoint();

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationsResponse) {}
