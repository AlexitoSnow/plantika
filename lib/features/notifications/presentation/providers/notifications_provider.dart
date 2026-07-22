import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/notifications/domain/domain.dart';

part 'notifications_provider.g.dart';

const List<AppNotification> mockNotifications = [
  AppNotification(
    id: '1',
    title: '💧 Recordatorio de Riego',
    message: 'Es hora de regar tu Monstera Deliciosa.',
    timeAgo: 'Hace 10 min',
    iconEmoji: '💧',
  ),
  AppNotification(
    id: '2',
    title: '🌿 Diagnóstico Listo',
    message: 'Tu análisis de zona determinó un 98% de compatibilidad.',
    timeAgo: 'Hace 1 hora',
    iconEmoji: '🌿',
  ),
  AppNotification(
    id: '3',
    title: '💬 Nuevo Comentario',
    message: 'JardineroUrbano comentó en tu publicación.',
    timeAgo: 'Hace 3 horas',
    iconEmoji: '💬',
  ),
];

@riverpod
List<AppNotification> notifications(Ref ref) {
  return mockNotifications;
}
