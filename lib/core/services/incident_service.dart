import 'dart:async';

import 'offline_storage_service.dart';

class IncidentService {
  static final IncidentService instance = IncidentService._();
  IncidentService._();

  /// Simula envío de incidente. Si hay conexión (OfflineStorageService.isOnline)
  /// devuelve true; si no, guarda localmente y devuelve false.
  Future<bool> sendIncident(Map<String, dynamic> incident) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final offline = OfflineStorageService.instance;
    if (offline.isOnline) {
      // Simular envío exitoso
      return true;
    } else {
      // Guardar localmente
      await offline.saveIncident(incident);
      return false;
    }
  }
}
