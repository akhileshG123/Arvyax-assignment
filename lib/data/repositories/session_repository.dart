import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/session_state.dart';

class SessionRepository {
  static const String _sessionKey = 'active_session';

  Future<void> saveSession(SessionState state) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, json.encode(state.toJson()));
  }

  Future<SessionState?> loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString(_sessionKey);
      if (jsonStr == null) return null;
      return SessionState.fromJson(
          json.decode(jsonStr) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}
