import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/airdrop.dart';
import '../models/user_preferences.dart';
import '../config/api_config.dart';

class ApiService {
  // Use ApiConfig for flexible URL management
  static const String baseUrl = ApiConfig.baseUrl;

  // Airdrops
  Future<List<Airdrop>> getAirdrops({
    String? exchange,
    bool? verified,
    int? maxRisk,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, String>{};
    if (exchange != null) queryParams['exchange'] = exchange;
    if (verified != null) queryParams['verified'] = verified.toString();
    if (maxRisk != null) queryParams['maxRisk'] = maxRisk.toString();
    queryParams['page'] = page.toString();
    queryParams['limit'] = limit.toString();

    final uri = Uri.parse(
      '$baseUrl/airdrops',
    ).replace(queryParameters: queryParams);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> airdropsJson = data['data'] as List;
      return airdropsJson.map((json) => Airdrop.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load airdrops');
    }
  }

  Future<Airdrop> getAirdrop(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/airdrops/$id'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Airdrop.fromJson(data['data']);
    } else {
      throw Exception('Failed to load airdrop');
    }
  }

  // User Preferences
  Future<UserPreferences> getUserPreferences(String userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/preferences?userId=$userId'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return UserPreferences.fromJson(data['data']);
    } else {
      throw Exception('Failed to load preferences');
    }
  }

  Future<UserPreferences> saveUserPreferences(
    UserPreferences preferences,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/preferences'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(preferences.toJson()),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return UserPreferences.fromJson(data['data']);
    } else {
      throw Exception('Failed to save preferences');
    }
  }

  // Scam Reports
  Future<void> reportScam({
    required String airdropId,
    required String userId,
    required String reason,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/reports'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'airdrop_id': airdropId,
        'user_id': userId,
        'reason': reason,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to report scam');
    }
  }

  // Exchanges
  Future<List<String>> getExchanges() async {
    final response = await http.get(Uri.parse('$baseUrl/exchanges'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> exchangesJson = data['exchanges'] as List;
      return exchangesJson.map((exchange) => exchange as String).toList();
    } else {
      throw Exception('Failed to load exchanges');
    }
  }
}
