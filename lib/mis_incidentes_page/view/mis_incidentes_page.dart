import 'package:flutter/material.dart';
import 'package:segcdmx_app/core/services/offline_storage_service.dart';

class MisIncidentesPage extends StatefulWidget {
  const MisIncidentesPage({super.key});

  @override
  State<MisIncidentesPage> createState() => _MisIncidentesPageState();
}

class _MisIncidentesPageState extends State<MisIncidentesPage> {
  List<Map<String, dynamic>> _incidents = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _load();
    });
  }

  Future<void> _load() async {
    final list = await OfflineStorageService.instance.getSavedIncidents();
    setState(() {
      _incidents = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Incidentes'),
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _incidents.isEmpty
          ? Center(
              child: Text(
                'No hay incidentes guardados',
                style: theme.textTheme.bodyLarge,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16.0),
              itemCount: _incidents.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final it = _incidents[index];
                final tipo = it['type']?.toString() ?? 'Desconocido';
                final desc = it['description']?.toString() ?? '';
                final status = it['status']?.toString() ?? 'pendiente';
                return Card(
                  child: ListTile(
                    title: Text(tipo),
                    subtitle: Text(desc),
                    trailing: Text(status),
                  ),
                );
              },
            ),
    );
  }
}
