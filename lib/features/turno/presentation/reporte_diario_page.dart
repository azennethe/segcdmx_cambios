import 'package:flutter/material.dart';

class ReporteDiarioPage extends StatefulWidget {
  const ReporteDiarioPage({super.key});

  @override
  State<ReporteDiarioPage> createState() => _ReporteDiarioPageState();
}

class _ReporteDiarioPageState extends State<ReporteDiarioPage> {
  final List<Map<String, dynamic>> _tareas = [
    {'id': 1, 'titulo': 'Revisar zona asignada', 'completada': false},
    {'id': 2, 'titulo': 'Realizar rondas de vigilancia', 'completada': false},
    {'id': 3, 'titulo': 'Verificar equipos de emergencia', 'completada': false},
    {'id': 4, 'titulo': 'Reportar incidentes detectados', 'completada': false},
    {'id': 5, 'titulo': 'Coordinar con compañeros', 'completada': false},
  ];

  final TextEditingController _notasController = TextEditingController();

  @override
  void dispose() {
    _notasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reporte Diario'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tareas del Día',
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ..._tareas.map((tarea) {
              return Card(
                color: const Color(0xFF2A2D32),
                child: CheckboxListTile(
                  value: tarea['completada'] as bool,
                  onChanged: (value) {
                    setState(() {
                      tarea['completada'] = value ?? false;
                    });
                  },
                  title: Text(
                    tarea['titulo']?.toString() ?? 'Tarea',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      decoration: (tarea['completada'] as bool)
                          ? TextDecoration.lineThrough
                          : null,
                      decorationColor: Colors.grey,
                    ),
                  ),
                  activeColor: Colors.green[600],
                ),
              );
            }),
            const SizedBox(height: 24),
            Text(
              'Notas Adicionales',
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notasController,
              maxLines: 6,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Escribe observaciones o notas del día...',
                hintStyle: TextStyle(color: Colors.grey[500]),
                filled: true,
                fillColor: const Color(0xFF2A2D32),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[700]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[700]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.blue[600]!),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[700],
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('CANCELAR'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Reporte diario enviado')),
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('ENVIAR REPORTE'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
