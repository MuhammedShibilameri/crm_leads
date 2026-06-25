import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import '../model/lead_model.dart';

class ApiService {
  static const String _baseUrl = 'https://crm-beta-api.vozlead.in/api/v2';

  static Future<String> login(String username, String password) async {
    final uri = kIsWeb
        ? Uri.parse(
            'https://corsproxy.io/?${Uri.encodeComponent('$_baseUrl/account/login/')}')
        : Uri.parse('$_baseUrl/account/login/');

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    print('Login status: ${response.statusCode}');
    print('Login body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['data']?['token']?.toString() ?? '';
      if (token.isEmpty) throw Exception('Token not found: ${response.body}');
      return token;
    } else {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Login failed');
    }
  }

  static Future<List<LeadModel>> getLeads(String token) async {
    try {
      final uri = kIsWeb
          ? Uri.parse(
              'https://corsproxy.io/?${Uri.encodeComponent('$_baseUrl/lead/lead_list/')}')
          : Uri.parse('$_baseUrl/lead/lead_list/');

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Token $token',
          'Content-Type': 'application/json',
        },
      );

      print('Leads status: ${response.statusCode}');
      print('Leads body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        List rawList = [];
        if (data is Map) {
          final dataMap = data['data'];
          if (dataMap is Map) {
            rawList = dataMap['leads'] ?? [];
          }
        }

        final leads = rawList
            .map((e) => LeadModel.fromJson(e as Map<String, dynamic>))
            .toList();

        final box = Hive.box<LeadModel>('leads');
        await box.clear();
        await box.addAll(leads);

        return leads;
      } else {
        throw Exception('Failed: ${response.statusCode}');
      }
    } catch (e) {
      final box = Hive.box<LeadModel>('leads');
      if (box.isNotEmpty) return box.values.toList();
      rethrow;
    }
  }
}