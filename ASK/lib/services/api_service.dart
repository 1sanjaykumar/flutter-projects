// lib/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/topic.dart';

class ApiService {
  // ⚠️ IMPORTANT: 'localhost' won't work. Use '10.0.2.2' for the Android Emulator.
  // For a physical device, use your computer's local network IP (e.g., 192.168.1.10).
  static const String _baseUrl = "http://192.168.1.12:5000/api";

  Future<List<Topic>> fetchTopicsBySubject(String subject) async {
    final String encodedSubject = Uri.encodeComponent(subject);
    final String url = "$_baseUrl/questions/by-subject?subject=$encodedSubject";
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        List<Topic> topics = body.map((dynamic item) => Topic.fromJson(item)).toList();

        // Sort topics by count in descending order, as requested.
        topics.sort((a, b) => b.count.compareTo(a.count));

        return topics;
      } else {
        throw Exception("Failed to load topics (Status code: ${response.statusCode})");
      }
    } catch (e) {
      throw Exception("An error occurred: $e");
    }
  }
}