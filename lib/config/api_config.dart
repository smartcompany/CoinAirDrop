/// API Configuration
///
/// This file contains the API endpoint configuration.
/// Change between production and development as needed.

class ApiConfig {
  // Production server
  static const String production = 'https://coinairdropserver.onrender.com/api';

  // Local development server
  static const String development = 'http://localhost:3001/api';

  // Android emulator (local server)
  static const String androidEmulator = 'http://10.0.2.2:3001/api';

  // Currently active API URL
  static const String baseUrl =
      production; // Change to 'development' or 'androidEmulator' for local testing

  // Server endpoints
  static const String airdrops = '$baseUrl/airdrops';
  static const String preferences = '$baseUrl/preferences';
  static const String reports = '$baseUrl/reports';
  static const String crawler = '$baseUrl/crawler/run';
}
