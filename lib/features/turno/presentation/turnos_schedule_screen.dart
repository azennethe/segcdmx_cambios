import 'package:flutter/material.dart';
import 'package:segcdmx_app/core/services/user_service.dart';

class TurnosScheduleScreen extends StatefulWidget {
  const TurnosScheduleScreen({super.key});

  @override
  State<TurnosScheduleScreen> createState() => _TurnosScheduleScreenState();
}

class _TurnosScheduleScreenState extends State<TurnosScheduleScreen> {
  final List<Map<String, dynamic>> _schedule = [
    {
      'dia': 'Lunes',
      'turnos': [
        {
          'hora': '06:00 - 14:00',
          'agente': 'Juan Pérez',
          'estado': 'terminado',
        },
        {
          'hora': '14:00 - 22:00',
          'agente': 'Carlos García',
          'estado': 'activo',
        },
        {
          'hora': '22:00 - 06:00',
          'agente': 'Miguel López',
          'estado': 'pendiente',
        },
      ],
    },
    {
      'dia': 'Martes',
      'turnos': [
        {
          'hora': '06:00 - 14:00',
          'agente': 'Ana Rodríguez',
          'estado': 'terminado',
        },
        {
          'hora': '14:00 - 22:00',
          'agente': 'Carlos García',
          'estado': 'activo',
        },
        {
          'hora': '22:00 - 06:00',
          'agente': 'Pedro Sánchez',
          'estado': 'pendiente',
        },
      ],
    },
    {
      'dia': 'Miércoles',
      'turnos': [
        {
          'hora': '06:00 - 14:00',
          'agente': 'Laura Martínez',
          'estado': 'terminado',
        },
        {
          'hora': '14:00 - 22:00',
          'agente': 'Carlos García',
          'estado': 'activo',
        },
        {
          'hora': '22:00 - 06:00',
          'agente': 'Roberto Díaz',
          'estado': 'pendiente',
        },
      ],
    },
    {
      'dia': 'Jueves',
      'turnos': [
        {
          'hora': '06:00 - 14:00',
          'agente': 'María López',
          'estado': 'terminado',
        },
        {
          'hora': '14:00 - 22:00',
          'agente': 'Carlos García',
          'estado': 'activo',
        },
        {
          'hora': '22:00 - 06:00',
          'agente': 'Fernando García',
          'estado': 'pendiente',
        },
      ],
    },
    {
      'dia': 'Viernes',
      'turnos': [
        {
          'hora': '06:00 - 14:00',
          'agente': 'Sofía Ruiz',
          'estado': 'terminado',
        },
        {
          'hora': '14:00 - 22:00',
          'agente': 'Carlos García',
          'estado': 'activo',
        },
        {
          'hora': '22:00 - 06:00',
          'agente': 'Diego Jiménez',
          'estado': 'pendiente',
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentUser = UserService.instance.currentUser ?? 'Usuario';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Horarios de Turnos'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Leyenda de estados
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2D32),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[800]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Simbología',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildLegendItem('Activo', Colors.green[600]!),
                  _buildLegendItem('Pendiente', Colors.orange[600]!),
                  _buildLegendItem('Terminado', Colors.grey[600]!),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Turnos por día
            ..._schedule.map((daySchedule) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    daySchedule['dia'].toString(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...(daySchedule['turnos'] as List<Map<String, dynamic>>).map((
                    turno,
                  ) {
                    final agenteName = turno['agente'].toString();
                    final isCurrentUser = currentUser.isNotEmpty
                        ? agenteName.toLowerCase().contains(
                            currentUser.toLowerCase(),
                          )
                        : false;
                    final statusColor = _getStatusColor(
                      turno['estado'].toString(),
                    );

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2D32),
                        borderRadius: BorderRadius.circular(8),
                        border: Border(
                          left: BorderSide(color: statusColor, width: 4),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                turno['hora'].toString(),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  turno['estado'].toString().toUpperCase(),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: statusColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.person,
                                color: Colors.grey[400],
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                turno['agente'].toString(),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: isCurrentUser
                                      ? Colors.green[400]
                                      : Colors.white,
                                  fontWeight: isCurrentUser
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              if (isCurrentUser)
                                Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green[600],
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    'TÚ',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 20),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'activo':
        return Colors.green[600]!;
      case 'pendiente':
        return Colors.orange[600]!;
      case 'terminado':
        return Colors.grey[600]!;
      default:
        return Colors.grey[600]!;
    }
  }
}
