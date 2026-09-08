import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

/// Test configuration — mirrors supabase/.env.local
const _supabaseUrl = String.fromEnvironment(
  'SUPABASE_URL',
  defaultValue: 'http://127.0.0.1:53886',
);
const _anonKey = String.fromEnvironment(
  'SUPABASE_ANON_KEY',
  defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdEDwNnnxkLXYs5N6C8E50',
);
const _serviceKey = String.fromEnvironment(
  'SUPABASE_SERVICE_KEY',
  defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImV4cCI6MTk4MzgxMjk5Nn0.EGIM96RAZ35e0nKQ1AuJN5gEFM5iwTnKTIiR0nS2z94',
);

/// Auth client for admin operations (create/delete test users)
http.Client? _authClient;

http.Client get _adminClient {
  _authClient ??= http.Client();
  return _authClient!;
}

Map<String, String> get _svcHeaders => {
      'apikey': _anonKey,
      'Authorization': 'Bearer $_serviceKey',
      'Content-Type': 'application/json',
    };

Map<String, String> get _anonHeaders => {
      'apikey': _anonKey,
      'Content-Type': 'application/json',
    };

/// Creates a test auth user via admin API.
/// Returns the user's ID.
Future<String> createTestAuthUser({
  required String email,
  String password = 'Pass1234!',
  bool confirmEmail = true,
  String? id,
}) async {
  final uri = Uri.parse('$_supabaseUrl/auth/v1/admin/users');
  final body = {
    'email': email,
    'password': password,
    'email_confirm': confirmEmail,
    if (id != null) 'id': id,
  };
  final resp = await _adminClient.post(uri, headers: _svcHeaders, body: jsonEncode(body));
  if (resp.statusCode != 200) {
    throw Exception('Failed to create user: ${resp.body}');
  }
  final data = jsonDecode(resp.body) as Map<String, dynamic>;
  return data['id'] as String;
}

/// Deletes a test auth user via admin API.
Future<void> deleteTestAuthUser(String userId) async {
  final uri = Uri.parse('$_supabaseUrl/auth/v1/admin/users/$userId');
  await _adminClient.delete(uri, headers: _svcHeaders);
}

/// Signs in a test user and returns the JWT access token.
Future<String> signInUser(String email, String password) async {
  final uri = Uri.parse('$_supabaseUrl/auth/v1/token?grant_type=password');
  final resp = await _adminClient.post(
    uri,
    headers: _anonHeaders,
    body: jsonEncode({'email': email, 'password': password}),
  );
  if (resp.statusCode != 200) {
    throw Exception('Failed to sign in: ${resp.body}');
  }
  final data = jsonDecode(resp.body) as Map<String, dynamic>;
  return data['access_token'] as String;
}

/// Seeds a ride via service_role (bypasses RLS).
Future<void> seedRide(Map<String, dynamic> ride) async {
  final uri = Uri.parse('$_supabaseUrl/rest/v1/rides');
  final resp = await _adminClient.post(
    uri,
    headers: {..._svcHeaders, 'Prefer': 'return=minimal'},
    body: jsonEncode(ride),
  );
  if (resp.statusCode != 201 && resp.statusCode != 200) {
    throw Exception('Failed to seed ride: ${resp.body}');
  }
}

/// Seeds data via service_role (bypasses RLS).
Future<void> seedTable(String table, Map<String, dynamic> data) async {
  final uri = Uri.parse('$_supabaseUrl/rest/v1/$table');
  final resp = await _adminClient.post(
    uri,
    headers: {..._svcHeaders, 'Prefer': 'return=minimal'},
    body: jsonEncode(data),
  );
  if (resp.statusCode != 201 && resp.statusCode != 200) {
    throw Exception('Failed to seed $table: ${resp.body}');
  }
}

/// Deletes data from a table via service_role.
Future<void> deleteFromTable(String table, String column, String value) async {
  final uri = Uri.parse('$_supabaseUrl/rest/v1/$table?${column}=eq.$value');
  await _adminClient.delete(uri, headers: _svcHeaders);
}

/// Gets a fresh OTP code from Mailpit for the given email.
Future<String> getOtpFromMailpit(String email) async {
  final uri = Uri.parse('http://127.0.0.1:53384/api/v1/messages');
  final resp = await http.get(uri);
  if (resp.statusCode != 200) {
    throw Exception('Mailpit not reachable: ${resp.statusCode}');
  }
  final messages = jsonDecode(resp.body)['messages'] as List<dynamic>;
  for (final msg in messages) {
    final to = msg['To'] as List<dynamic>? ?? [];
    for (final t in to) {
      if (t['Mailbox'] == email.split('@')[0] && t['Domain'] == email.split('@')[1]) {
        final body = msg['Text'] as String? ?? '';
        // OTP is a 6-digit code in the email body
        final otpMatch = RegExp(r'\b(\d{6})\b').firstMatch(body);
        if (otpMatch != null) return otpMatch.group(1)!;
      }
    }
  }
  throw Exception('OTP not found for $email in Mailpit');
}

/// Resets Supabase to seed state via `make supabase-reset`.
Future<void> resetTestDatabase() async {
  final process = await Process.run('make', ['supabase-reset']);
  if (process.exitCode != 0) {
    throw Exception('Failed to reset database: ${process.stderr}');
  }
}

/// Waits for the app to settle after a navigation action.
Future<void> settle(WidgetTester tester, [Duration duration = const Duration(seconds: 2)]) async {
  await tester.pumpAndSettle(duration);
}

/// Finds widgets by a string-based ValueKey.
Finder findKey(String key) => find.byKey(ValueKey(key));

/// Cleans up test resources.
Future<void> closeTestClient() async {
  _authClient?.close();
  _authClient = null;
}
