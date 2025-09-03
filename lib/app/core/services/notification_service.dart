import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  // Initialiser le service
  static Future<void> initialize() async {
    // Configuration des notifications locales
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Configuration des notifications Firebase
    await _configureFirebaseMessaging();
  }

  // Configurer Firebase Messaging
  static Future<void> _configureFirebaseMessaging() async {
    // Demander les permissions
    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // Obtenir le token FCM
      final token = await _firebaseMessaging.getToken();
      print('FCM Token: $token');

      // Écouter les messages en premier plan
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // Écouter les messages en arrière-plan
      FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

      // Écouter les messages de données
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        if (message.data.isNotEmpty) {
          _handleDataMessage(message.data);
        }
      });
    }
  }

  // Gérer les messages en premier plan
  static void _handleForegroundMessage(RemoteMessage message) {
    print('Message reçu en premier plan: ${message.notification?.title}');
    
    // Afficher une notification locale
    showLocalNotification(
      title: message.notification?.title ?? 'Nouvelle notification',
      body: message.notification?.body ?? '',
      payload: message.data.toString(),
    );
  }

  // Gérer les messages en arrière-plan
  static void _handleBackgroundMessage(RemoteMessage message) {
    print('Message reçu en arrière-plan: ${message.notification?.title}');
    // Navigation ou action spécifique
  }

  // Gérer les messages de données
  static void _handleDataMessage(Map<String, dynamic> data) {
    print('Message de données reçu: $data');
    
    // Traiter les données selon le type
    final type = data['type'];
    switch (type) {
      case 'proposal':
        _handleProposalNotification(data);
        break;
      case 'campaign':
        _handleCampaignNotification(data);
        break;
      case 'brand_fit':
        _handleBrandFitNotification(data);
        break;
      case 'creative':
        _handleCreativeNotification(data);
        break;
      default:
        print('Type de notification non reconnu: $type');
    }
  }

  // Gérer les notifications de proposition
  static void _handleProposalNotification(Map<String, dynamic> data) {
    final title = data['title'] ?? 'Nouvelle proposition';
    final body = data['body'] ?? 'Vous avez reçu une nouvelle proposition commerciale';
    
    showLocalNotification(
      title: title,
      body: body,
      payload: 'proposal:${data['proposalId']}',
    );
  }

  // Gérer les notifications de campagne
  static void _handleCampaignNotification(Map<String, dynamic> data) {
    final title = data['title'] ?? 'Mise à jour de campagne';
    final body = data['body'] ?? 'Votre campagne a été mise à jour';
    
    showLocalNotification(
      title: title,
      body: body,
      payload: 'campaign:${data['campaignId']}',
    );
  }

  // Gérer les notifications de compatibilité marque
  static void _handleBrandFitNotification(Map<String, dynamic> data) {
    final title = data['title'] ?? 'Nouveau score de compatibilité';
    final body = data['body'] ?? 'Un nouveau score de compatibilité est disponible';
    
    showLocalNotification(
      title: title,
      body: body,
      payload: 'brand_fit:${data['artistId']}:${data['brandId']}',
    );
  }

  // Gérer les notifications créatives
  static void _handleCreativeNotification(Map<String, dynamic> data) {
    final title = data['title'] ?? 'Contenu créatif généré';
    final body = data['body'] ?? 'Votre contenu créatif est prêt';
    
    showLocalNotification(
      title: title,
      body: body,
      payload: 'creative:${data['creativeId']}',
    );
  }

  // Afficher une notification locale
  static Future<void> showLocalNotification({
    required String title,
    required String body,
    String? payload,
    NotificationImportance importance = NotificationImportance.defaultImportance,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'artist_brand_deals_channel',
      'Artist Brand Deals',
      channelDescription: 'Notifications de la plateforme Artist Brand Deals',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      enableVibration: true,
      enableLights: true,
      color: const Color(0xFF6366F1), // Couleur primaire de l'app
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      details,
      payload: payload,
    );
  }

  // Afficher une notification programmée
  static Future<void> showScheduledNotification({
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'artist_brand_deals_scheduled_channel',
      'Artist Brand Deals - Programmé',
      channelDescription: 'Notifications programmées de la plateforme Artist Brand Deals',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.zonedSchedule(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      scheduledDate as tz.TZDateTime,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: payload,
    );
  }

  // Afficher une notification avec actions
  static Future<void> showNotificationWithActions({
    required String title,
    required String body,
    required List<NotificationAction> actions,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'artist_brand_deals_actions_channel',
      'Artist Brand Deals - Actions',
      channelDescription: 'Notifications avec actions de la plateforme Artist Brand Deals',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      enableVibration: true,
      enableLights: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      details,
      payload: payload,
    );
  }

  // Annuler une notification
  static Future<void> cancelNotification(int id) async {
    await _localNotifications.cancel(id);
  }

  // Annuler toutes les notifications
  static Future<void> cancelAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  // Obtenir les notifications en attente
  static Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _localNotifications.pendingNotificationRequests();
  }

  // Gérer le tap sur une notification
  static void _onNotificationTapped(NotificationResponse response) {
    print('Notification tapée: ${response.payload}');
    
    // Traiter le payload selon le type
    if (response.payload != null) {
      final parts = response.payload!.split(':');
      if (parts.isNotEmpty) {
        final type = parts[0];
        switch (type) {
          case 'proposal':
            // Naviguer vers la proposition
            _navigateToProposal(parts[1]);
            break;
          case 'campaign':
            // Naviguer vers la campagne
            _navigateToCampaign(parts[1]);
            break;
          case 'brand_fit':
            // Naviguer vers le score de compatibilité
            if (parts.length >= 3) {
              _navigateToBrandFit(parts[1], parts[2]);
            }
            break;
          case 'creative':
            // Naviguer vers le contenu créatif
            _navigateToCreative(parts[1]);
            break;
        }
      }
    }
  }

  // Navigation vers une proposition
  static void _navigateToProposal(String proposalId) {
    // TODO: Implémenter la navigation
    print('Navigation vers la proposition: $proposalId');
  }

  // Navigation vers une campagne
  static void _navigateToCampaign(String campaignId) {
    // TODO: Implémenter la navigation
    print('Navigation vers la campagne: $campaignId');
  }

  // Navigation vers un score de compatibilité
  static void _navigateToBrandFit(String artistId, String brandId) {
    // TODO: Implémenter la navigation
    print('Navigation vers le score de compatibilité: $artistId - $brandId');
  }

  // Navigation vers un contenu créatif
  static void _navigateToCreative(String creativeId) {
    // TODO: Implémenter la navigation
    print('Navigation vers le contenu créatif: $creativeId');
  }

  // S'abonner à un topic
  static Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  // Se désabonner d'un topic
  static Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }

  // Obtenir le token FCM
  static Future<String?> getFCMToken() async {
    return await _firebaseMessaging.getToken();
  }

  // Supprimer le token FCM
  static Future<void> deleteFCMToken() async {
    await _firebaseMessaging.deleteToken();
  }
}

// Classe pour les actions de notification
class NotificationAction {
  final String id;
  final String title;
  final String? icon;

  const NotificationAction({
    required this.id,
    required this.title,
    this.icon,
  });
}

// Énumération pour l'importance des notifications
enum NotificationImportance {
  low,
  defaultImportance,
  high,
  urgent,
}

// Extension pour convertir en Importance Android
extension NotificationImportanceExtension on NotificationImportance {
  Importance get androidImportance {
    switch (this) {
      case NotificationImportance.low:
        return Importance.low;
      case NotificationImportance.defaultImportance:
        return Importance.defaultImportance;
      case NotificationImportance.high:
        return Importance.high;
      case NotificationImportance.urgent:
        return Importance.max;
    }
  }
}



