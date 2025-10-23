/// API Configuration
///
/// This file contains the API endpoint configuration.
/// Change between production and development as needed.

class ApiConfig {
  // Production server
  static const String production = 'https://coinairdropserver.onrender.com/api';

  // Local development server (port 3002)
  static const String development = 'http://127.0.0.1:3002/api';

  // Currently active API URL
  static const String baseUrl =
      development; // Change to 'production' for production server

  // Server endpoints
  static const String airdrops = '$baseUrl/airdrops';
  static const String preferences = '$baseUrl/preferences';
  static const String reports = '$baseUrl/reports';
  static const String crawler = '$baseUrl/crawler/run';
}
