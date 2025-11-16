import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:segcdmx_app/incident_confirmation_page/cubit/incident_confirmation_cubit.dart';
import 'package:segcdmx_app/features/incidentes/controller/incident_controller.dart';
import 'package:segcdmx_app/features/media/controller/media_controller.dart';
// import 'package:segcdmx_app/router/app_router.dart';
import 'package:segcdmx_app/incident_confirmation_page/view/incident_confirmation_page.dart';

class AddEvidencePage extends StatefulWidget {
  const AddEvidencePage({super.key});

  @override
  State<AddEvidencePage> createState() => _AddEvidencePageState();
}

class _AddEvidencePageState extends State<AddEvidencePage> {
  final MediaController _mediaController = MediaController();
  final List<String> _selectedMediaPaths = [];
  final IncidentConfirmationCubit _confirmationCubit = IncidentConfirmationCubit();

  @override
  void dispose() {
    _confirmationCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: const Text("Adjuntar Evidencia"),
          backgroundColor: theme.scaffoldBackgroundColor,
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        if (_selectedMediaPaths.length >= 5) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Máximo 5 archivos')),
                          );
                          return;
                        }
                        final file = await _mediaController.takePhoto();
                        if (file != null && mounted) {
                          setState(() => _selectedMediaPaths.add(file.path));
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text(
                        'ABRIR CÁMARA (Foto / Video)',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () async {
                        if (_selectedMediaPaths.length >= 5) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Máximo 5 archivos')),
                          );
                          return;
                        }
                        final files = await _mediaController
                            .pickMultipleFromGallery();
                        if (files != null && mounted) {
                          setState(
                            () => _selectedMediaPaths.addAll(
                              files.map((f) => f.path),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: const Color(0xFF2A2D32),
                      ),
                      icon: const Icon(Icons.image),
                      label: const Text(
                        'Seleccionar de Galería',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "Puede adjuntar hasta 5 fotos o 30 segundos de video",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "(${_selectedMediaPaths.length}/5 archivos)",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.blue[400],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _selectedMediaPaths.isEmpty
                        ? Center(
                            child: Text(
                              'No hay archivos seleccionados',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            children: _selectedMediaPaths.map((path) {
                              return Card(
                                clipBehavior: Clip.antiAlias,
                                child: Stack(
                                  children: [
                                    Container(
                                      color: Colors.grey[700],
                                      child: Center(
                                        child: Text(
                                          path.split('/').last.substring(0, 15),
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(
                                            () => _selectedMediaPaths.remove(
                                              path,
                                            ),
                                          );
                                        },
                                        child: const Icon(
                                          Icons.cancel,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GestureDetector(
                  onTap: () async {
                    // Enviar reporte usando el controlador -> el servicio decidirá online/offline
                    final controller = IncidentController();
                    final incident = {
                      'type': 'No especificado',
                      'description': 'Evidencia adjunta',
                      'timestamp': DateTime.now().toIso8601String(),
                      'status': 'pendiente',
                    };
                    final success = await controller.submitIncident(incident);
                    // si success == true -> enviado (isOffline = false)
                    if (!mounted) return;
                    _confirmationCubit.showConfirmation(!success);
                    await Navigator.push<void>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: _confirmationCubit,
                          child: const IncidentConfirmationPage(),
                        ),
                      ),
                    );
                  },
                  child: ElevatedButton(
                    onPressed:
                        null, // Disable ElevatedButton's own onPressed to avoid double-tap or confusion
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      'ENVIAR REPORTE DE INCIDENTE',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }
}
