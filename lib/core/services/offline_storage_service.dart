import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class OfflineStorageService {
  static final OfflineStorageService instance = OfflineStorageService._();
  OfflineStorageService._();

  static const _kSavedIncidentsKey = 'saved_incidents';

  Future<void> saveIncident(Map<String, dynamic> incident) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_kSavedIncidentsKey) ?? [];
    list.add(jsonEncode(incident));
    await prefs.setStringList(_kSavedIncidentsKey, list);
  }

  Future<List<Map<String, dynamic>>> getSavedIncidents() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_kSavedIncidentsKey) ?? [];
    return list
        .map(
          (e) =>
              Map<String, dynamic>.from(jsonDecode(e) as Map<String, dynamic>),
        )
        .toList();
  }

  Future<void> clearSavedIncidents() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSavedIncidentsKey);
  }

  /// Simula el estado de conexión.
  /// En una implementación real usar `connectivity_plus`.
  bool isOnline = true; // flag modificable para pruebas
}
