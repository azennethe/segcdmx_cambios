import 'package:segcdmx_app/core/services/incident_service.dart';

class IncidentController {
  final IncidentService _service = IncidentService.instance;

  Future<bool> submitIncident(Map<String, dynamic> incident) async {
    return await _service.sendIncident(incident);
  }
}
