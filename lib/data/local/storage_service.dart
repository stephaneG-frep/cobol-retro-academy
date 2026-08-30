import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/models/models.dart';

/// Couche d'accès au stockage local (SharedPreferences).
///
/// Toutes les données de progression, favoris et codes sauvegardés sont
/// persistées en JSON dans SharedPreferences, ce qui fonctionne hors ligne
/// sur toutes les plateformes (Android, iOS, web, desktop).
class StorageService {
  SharedPreferences? _prefs;

  Future<SharedPreferences> get _instance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<String?> readString(String key) async {
    final prefs = await _instance;
    return prefs.getString(key);
  }

  Future<void> writeString(String key, String value) async {
    final prefs = await _instance;
    await prefs.setString(key, value);
  }

  Future<List<String>> readStringList(String key) async {
    final prefs = await _instance;
    return prefs.getStringList(key) ?? const [];
  }

  Future<void> writeStringList(String key, List<String> value) async {
    final prefs = await _instance;
    await prefs.setStringList(key, value);
  }

  Future<int> readInt(String key, {int fallback = 0}) async {
    final prefs = await _instance;
    return prefs.getInt(key) ?? fallback;
  }

  Future<void> writeInt(String key, int value) async {
    final prefs = await _instance;
    await prefs.setInt(key, value);
  }

  Future<double> readDouble(String key, {double fallback = 0}) async {
    final prefs = await _instance;
    return prefs.getDouble(key) ?? fallback;
  }

  Future<void> writeDouble(String key, double value) async {
    final prefs = await _instance;
    await prefs.setDouble(key, value);
  }

  Future<bool> readBool(String key, {bool fallback = false}) async {
    final prefs = await _instance;
    return prefs.getBool(key) ?? fallback;
  }

  Future<void> writeBool(String key, bool value) async {
    final prefs = await _instance;
    await prefs.setBool(key, value);
  }

  Future<void> remove(String key) async {
    final prefs = await _instance;
    await prefs.remove(key);
  }

  // --- Helpers JSON ---

  Future<List<SavedCode>> readSavedCodes(String key) async {
    final raw = await readString(key);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => SavedCode.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> writeSavedCodes(String key, List<SavedCode> codes) async {
    await writeString(key, jsonEncode(codes.map((c) => c.toJson()).toList()));
  }
}
