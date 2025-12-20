import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/incident_model.dart';
import '../services/app_state.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incidents = ref.watch(incidentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإحصائيات والتقارير'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: incidents.when(
        data: (data) {
          final totalIncidents = data.length;
          final draftCount =
              data.where((i) => i.status == IncidentStatus.draft).length;
          final submittedCount =
              data.where((i) => i.status == IncidentStatus.submitted).length;
          final approvedCount =
              data.where((i) => i.status == IncidentStatus.approved).length;
          final underInvestigationCount = data
              .where((i) => i.status == IncidentStatus.underInvestigation)
              .length;
          final closedCount =
              data.where((i) => i.status == IncidentStatus.closed).length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'إجمالي الحوادث',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildStatCard('إجمالي الحوادث', totalIncidents.toString(),
                    Colors.blue, Icons.trending_up),
                const SizedBox(height: 12),
                _buildStatCard('المسودات', draftCount.toString(), Colors.grey,
                    Icons.edit),
                const SizedBox(height: 12),
                _buildStatCard('المعلقة', submittedCount.toString(),
                    Colors.orange, Icons.schedule),
                const SizedBox(height: 12),
                _buildStatCard('المعتمدة', approvedCount.toString(),
                    Colors.green, Icons.check_circle),
                const SizedBox(height: 12),
                _buildStatCard('قيد التحقيق', underInvestigationCount.toString(),
                    Colors.purple, Icons.assessment),
                const SizedBox(height: 12),
                _buildStatCard(
                    'المغلقة', closedCount.toString(), Colors.red, Icons.lock),
                const SizedBox(height: 32),
                const Text(
                  'توزيع الحوادث حسب النوع',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ..._buildIncidentTypeStats(data),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('تم تحميل التقرير بنجاح')),
                      );
                    },
                    icon: const Icon(Icons.download),
                    label: const Text('تحميل التقرير'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Text('خطأ: $error'),
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String label, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          Icon(icon, size: 40, color: color),
        ],
      ),
    );
  }

  List<Widget> _buildIncidentTypeStats(List<Incident> incidents) {
    final typeStats = <String, int>{};
    for (var incident in incidents) {
      typeStats[incident.incidentType] =
          (typeStats[incident.incidentType] ?? 0) + 1;
    }

    return typeStats.entries.map((entry) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  entry.value.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              Text(entry.key),
            ],
          ),
        ),
      );
    }).toList();
  }
}
