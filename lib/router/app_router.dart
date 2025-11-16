import 'package:flutter/material.dart';
import 'package:segcdmx_app/login/view/login_page.dart';
import 'package:segcdmx_app/home/view/home_page.dart';
import 'package:segcdmx_app/duty_page/view/duty_page.dart';
import 'package:segcdmx_app/report_incident_page/view/report_incident_page.dart';
import 'package:segcdmx_app/add_evidence_page/view/add_evidence_page.dart';
import 'package:segcdmx_app/incident_confirmation_page/view/incident_confirmation_page.dart';
import 'package:segcdmx_app/equipment_page/view/equipment_page.dart';
import 'package:segcdmx_app/mis_incidentes_page/view/mis_incidentes_page.dart';
import 'package:segcdmx_app/features/turno/presentation/reporte_diario_page.dart';
import 'package:segcdmx_app/features/map/presentation/map_screen.dart';
import 'package:segcdmx_app/profile_page/view/profile_page_new.dart';
import 'package:segcdmx_app/features/turno/presentation/turnos_schedule_screen.dart';

class AppRouter {
  AppRouter._();

  static Future<T?> toLogin<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  static Future<T?> toHome<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  static Future<T?> toDuty<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const DutyPage()),
    );
  }

  static Future<T?> toReportIncident<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const ReportIncidentPage()),
    );
  }

  static Future<T?> toAddEvidence<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const AddEvidencePage()),
    );
  }

  static Future<T?> toIncidentConfirmation<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const IncidentConfirmationPage()),
    );
  }

  static Future<T?> toEquipment<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const EquipmentPage()),
    );
  }

  static Future<T?> toMisIncidentes<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const MisIncidentesPage()),
    );
  }

  static Future<T?> toDailyReport<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const ReporteDiarioPage()),
    );
  }

  static Future<T?> toMap<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const MapScreen()),
    );
  }

  static Future<T?> toProfile<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const ProfilePageNew()),
    );
  }

  static Future<T?> toTurnosSchedule<T>(BuildContext context) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => const TurnosScheduleScreen()),
    );
  }
}
