import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/metric_entry.dart';
import '../models/performance_data.dart';

class ApiService {
  // Base URL configuration for different environments
  // Android emulator requires 10.0.2.2 to access host machine's localhost
  static String get defaultBaseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';
    } else {
      return 'http://localhost:3000';
    }
  }

  final String baseUrl;
  final http.Client _client;

  ApiService({String? baseUrl, http.Client? client})
      : baseUrl = baseUrl ?? defaultBaseUrl,
        _client = client ?? http.Client();

  /// Fetches today's performance record from `GET /performance/today`
  Future<PerformanceData> getPerformanceToday() async {
    final uri = Uri.parse('$baseUrl/performance/today');
    try {
      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonBody = json.decode(response.body);
        return PerformanceData.fromJson(jsonBody);
      } else {
        throw HttpException(
            'Failed to load performance data (HTTP status ${response.statusCode})');
      }
    } catch (e) {
      debugPrint('ApiService error fetching $uri: $e');
      rethrow;
    }
  }

  /// Submits today's metric entry to `POST /metrics`
  Future<bool> postMetricEntry(MetricEntry entry) async {
    final uri = Uri.parse('$baseUrl/metrics');
    try {
      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(entry.toJson()),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        throw HttpException(
            'Failed to post metric entry (HTTP status ${response.statusCode})');
      }
    } catch (e) {
      debugPrint('ApiService error posting metric entry to $uri: $e');
      rethrow;
    }
  }
}
