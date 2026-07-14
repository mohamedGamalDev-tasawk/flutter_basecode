/// Contract for analytics tracking.
abstract class AnalyticsService {
  // ── Events ────────────────────────────────────────────────────────
  Future<void> logEvent(String name, {Map<String, Object>? parameters});
  Future<void> logLogin({String? method});
  Future<void> logSignUp({String? method});
  Future<void> logScreenView({required String screenName, String? screenClass});
  Future<void> logSearch({required String searchTerm});
  Future<void> logShare({
    required String contentType,
    required String itemId,
    String? method,
  });
  Future<void> logPurchase({
    required String itemId,
    required String itemName,
    double? value,
    String? currency,
  });
  Future<void> logAddToCart({
    required String itemId,
    required String itemName,
    double? value,
    String? currency,
  });
  Future<void> logRemoveFromCart({
    required String itemId,
    required String itemName,
  });
  Future<void> logBeginCheckout({double? value, String? currency});
  Future<void> logAddPaymentInfo({String? paymentType});
  Future<void> logRefund({required String itemId, String? currency});
  Future<void> logSelectContent({
    required String contentType,
    required String itemId,
  });
  Future<void> logTutorialComplete();
  Future<void> logError({required String errorCode, String? errorMessage});

  // ── User Properties ───────────────────────────────────────────────
  Future<void> setUserId(String id);
  Future<void> setUserProperty({required String name, required String? value});

  // ── Consent & Configuration ───────────────────────────────────────
  Future<void> setAnalyticsCollectionEnabled(bool enabled);
  Future<void> resetAnalyticsData();
}
