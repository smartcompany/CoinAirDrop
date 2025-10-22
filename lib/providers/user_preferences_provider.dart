import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_preferences.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';

class UserPreferencesProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final NotificationService _notificationService = NotificationService();

  UserPreferences? _preferences;
  bool _isLoading = false;
  String? _userId;

  UserPreferences? get preferences => _preferences;
  bool get isLoading => _isLoading;
  String? get userId => _userId;

  Future<void> initialize() async {
    // Get or create user ID
    final prefs = await SharedPreferences.getInstance();
    _userId = prefs.getString('user_id');

    if (_userId == null) {
      // Generate a simple user ID (in production, use proper auth)
      _userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      await prefs.setString('user_id', _userId!);
    }

    // Initialize notifications
    await _notificationService.initialize();

    // Load preferences
    await loadPreferences();
  }

  Future<void> loadPreferences() async {
    if (_userId == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      _preferences = await _apiService.getUserPreferences(_userId!);

      // Update FCM token if needed
      final fcmToken = await _notificationService.getToken();
      if (fcmToken != null && fcmToken != _preferences?.fcmToken) {
        _preferences = _preferences!.copyWith(fcmToken: fcmToken);
        await savePreferences(_preferences!);
      }
    } catch (e) {
      debugPrint('Error loading preferences: $e');
      // Create default preferences
      _preferences = UserPreferences(
        userId: _userId!,
        exchanges: ['binance', 'bybit', 'upbit', 'bithumb'],
        chains: [],
        maxRiskLevel: 70,
        pushEnabled: true,
        fcmToken: await _notificationService.getToken(),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> savePreferences(UserPreferences preferences) async {
    _isLoading = true;
    notifyListeners();

    try {
      _preferences = await _apiService.saveUserPreferences(preferences);
    } catch (e) {
      debugPrint('Error saving preferences: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleExchange(String exchange) async {
    if (_preferences == null) return;

    final exchanges = List<String>.from(_preferences!.exchanges);
    if (exchanges.contains(exchange)) {
      exchanges.remove(exchange);
    } else {
      exchanges.add(exchange);
    }

    await savePreferences(_preferences!.copyWith(exchanges: exchanges));
  }

  Future<void> setMaxRiskLevel(int level) async {
    if (_preferences == null) return;
    await savePreferences(_preferences!.copyWith(maxRiskLevel: level));
  }

  Future<void> togglePushNotifications(bool enabled) async {
    if (_preferences == null) return;
    await savePreferences(_preferences!.copyWith(pushEnabled: enabled));
  }
}
