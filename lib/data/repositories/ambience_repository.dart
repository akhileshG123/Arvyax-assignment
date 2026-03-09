import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/ambience.dart';

class AmbienceRepository {
  List<Ambience>? _cache;

  Future<List<Ambience>> getAmbiences() async {
    if (_cache != null) return _cache!;

    final jsonString = await rootBundle.loadString('assets/json/ambiences.json');
    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
    _cache = jsonList
        .map((e) => Ambience.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  Future<Ambience?> getAmbienceById(String id) async {
    final ambiences = await getAmbiences();
    try {
      return ambiences.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }
}
