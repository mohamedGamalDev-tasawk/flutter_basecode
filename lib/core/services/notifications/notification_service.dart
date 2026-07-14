/// Contract for push notification services.
abstract class NotificationService {
  Future<void> initialize();
  Future<String?> getToken();
  Future<void> requestPermission();

  /// Stream for handling messages while the app is in the foreground
  Stream<dynamic> get onMessage;

  /// Stream for handling when a user taps a notification while the app is in the background
  Stream<dynamic> get onMessageOpenedApp;

  /// Gets any message which caused the application to open from a terminated state
  Future<dynamic> getInitialMessage();

  /// Subscribes to a specific topic
  Future<void> subscribeToTopic(String topic);

  /// Unsubscribes from a specific topic
  Future<void> unsubscribeFromTopic(String topic);
}
