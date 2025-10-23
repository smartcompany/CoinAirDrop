import 'package:flutter/foundation.dart';
import '../models/airdrop.dart';
import '../services/api_service.dart';

class AirdropProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Airdrop> _airdrops = [];
  List<String> _exchanges = [];
  bool _isLoading = false;
  bool _isLoadingExchanges = false;
  String? _error;

  // Filters
  String? _selectedExchange;
  bool? _verifiedOnly;
  int? _maxRiskLevel;

  List<Airdrop> get airdrops => _airdrops;
  List<String> get exchanges => _exchanges;
  bool get isLoading => _isLoading;
  bool get isLoadingExchanges => _isLoadingExchanges;
  String? get error => _error;
  String? get selectedExchange => _selectedExchange;
  bool? get verifiedOnly => _verifiedOnly;
  int? get maxRiskLevel => _maxRiskLevel;

  Future<void> fetchAirdrops({bool refresh = false}) async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    if (refresh) {
      _airdrops = [];
    }
    notifyListeners();

    try {
      final airdrops = await _apiService.getAirdrops(
        exchange: _selectedExchange,
        verified: _verifiedOnly,
        maxRisk: _maxRiskLevel,
      );

      _airdrops = airdrops;
      _error = null;
    } catch (e) {
      _error = e.toString();
      debugPrint('Error fetching airdrops: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Airdrop?> getAirdropById(String id) async {
    try {
      return await _apiService.getAirdrop(id);
    } catch (e) {
      debugPrint('Error fetching airdrop: $e');
      return null;
    }
  }

  Future<void> fetchExchanges() async {
    if (_isLoadingExchanges) return;

    _isLoadingExchanges = true;
    _error = null;
    notifyListeners();

    try {
      final exchanges = await _apiService.getExchanges();
      _exchanges = exchanges;
    } catch (e) {
      _error = 'Failed to load exchanges: $e';
    } finally {
      _isLoadingExchanges = false;
      notifyListeners();
    }
  }

  void setExchangeFilter(String? exchange) {
    _selectedExchange = exchange;
    fetchAirdrops(refresh: true);
  }

  void setVerifiedFilter(bool? verified) {
    _verifiedOnly = verified;
    fetchAirdrops(refresh: true);
  }

  void setMaxRiskFilter(int? maxRisk) {
    _maxRiskLevel = maxRisk;
    fetchAirdrops(refresh: true);
  }

  void clearFilters() {
    _selectedExchange = null;
    _verifiedOnly = null;
    _maxRiskLevel = null;
    fetchAirdrops(refresh: true);
  }
}
