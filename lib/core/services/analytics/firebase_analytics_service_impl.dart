import 'package:firebase_analytics/firebase_analytics.dart';
import 'analytics_service.dart';

/// Firebase Analytics implementation of [AnalyticsService].
class FirebaseAnalyticsServiceImpl implements AnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  // ── Events ────────────────────────────────────────────────────────

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    await _analytics.logEvent(name: name, parameters: parameters);
  }

  @override
  Future<void> logLogin({String? method}) async {
    await _analytics.logLogin(loginMethod: method ?? 'unknown');
  }

  @override
  Future<void> logSignUp({String? method}) async {
    await _analytics.logSignUp(signUpMethod: method ?? 'unknown');
  }

  @override
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    await _analytics.logScreenView(
      screenName: screenName,
      screenClass: screenClass,
    );
  }

  @override
  Future<void> logSearch({required String searchTerm}) async {
    await _analytics.logSearch(searchTerm: searchTerm);
  }

  @override
  Future<void> logShare({
    required String contentType,
    required String itemId,
    String? method,
  }) async {
    await _analytics.logShare(
      contentType: contentType,
      itemId: itemId,
      method: method ?? 'unknown',
    );
  }

  @override
  Future<void> logPurchase({
    required String itemId,
    required String itemName,
    double? value,
    String? currency,
  }) async {
    await _analytics.logPurchase(
      currency: currency,
      value: value,
      items: [AnalyticsEventItem(itemId: itemId, itemName: itemName)],
    );
  }

  @override
  Future<void> logAddToCart({
    required String itemId,
    required String itemName,
    double? value,
    String? currency,
  }) async {
    await _analytics.logAddToCart(
      currency: currency,
      value: value,
      items: [AnalyticsEventItem(itemId: itemId, itemName: itemName)],
    );
  }

  @override
  Future<void> logRemoveFromCart({
    required String itemId,
    required String itemName,
  }) async {
    await _analytics.logRemoveFromCart(
      items: [AnalyticsEventItem(itemId: itemId, itemName: itemName)],
    );
  }

  @override
  Future<void> logBeginCheckout({double? value, String? currency}) async {
    await _analytics.logBeginCheckout(value: value, currency: currency);
  }

  @override
  Future<void> logAddPaymentInfo({String? paymentType}) async {
    await _analytics.logAddPaymentInfo(paymentType: paymentType);
  }

  @override
  Future<void> logRefund({required String itemId, String? currency}) async {
    await _analytics.logRefund(
      currency: currency,
      items: [AnalyticsEventItem(itemId: itemId)],
    );
  }

  @override
  Future<void> logSelectContent({
    required String contentType,
    required String itemId,
  }) async {
    await _analytics.logSelectContent(contentType: contentType, itemId: itemId);
  }

  @override
  Future<void> logTutorialComplete() async {
    await _analytics.logTutorialComplete();
  }

  @override
  Future<void> logError({
    required String errorCode,
    String? errorMessage,
  }) async {
    await _analytics.logEvent(
      name: 'app_error',
      parameters: {
        'error_code': errorCode,
        'error_message': ?errorMessage,
      },
    );
  }

  // ── User Properties ───────────────────────────────────────────────

  @override
  Future<void> setUserId(String id) async {
    await _analytics.setUserId(id: id);
  }

  @override
  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    await _analytics.setUserProperty(name: name, value: value);
  }

  // ── Consent & Configuration ───────────────────────────────────────

  @override
  Future<void> setAnalyticsCollectionEnabled(bool enabled) async {
    await _analytics.setAnalyticsCollectionEnabled(enabled);
  }

  @override
  Future<void> resetAnalyticsData() async {
    await _analytics.resetAnalyticsData();
  }
}
