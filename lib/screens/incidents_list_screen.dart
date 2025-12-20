import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/incident_model.dart';
import '../services/app_state.dart';

class IncidentsListScreen extends ConsumerWidget {
  final IncidentStatus? status;
  const IncidentsListScreen({Key? key, this.status}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = status == IncidentStatus.submitted
        ? submittedIncidentsProvider
        : status == IncidentStatus.approved
            ? approvedIncidentsProvider
            : status == IncidentStatus.underInvestigation
                ? null
                : incidentsProvider;

    final incidents = provider != null ? ref.watch(provider) : ref.watch(incidentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(status != null ? 'الحوادث - ${status.toString().split('.').last}' : 'جميع الحوادث'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: incidents.when(
        data: (data) {
          if (data.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list, size: 48, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'لا توجد حوادث',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final incident = data[index];
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed('/incident_detail',
                      arguments: incident);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'الرقم: ${incident.ornickNumber}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(incident.status)
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _getStatusColor(incident.status),
                              ),
                            ),
                            child: Text(
                              incident.status.toString().split('.').last,
                              style: TextStyle(
                                color: _getStatusColor(incident.status),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'الموقع: ${incident.incidentLocation}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'النوع: ${incident.incidentType}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'التاريخ: ${incident.createdDate.toString().split(' ')[0]}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Text('خطأ: $error'),
        ),
      ),
    );
  }

  Color _getStatusColor(IncidentStatus status) {
    switch (status) {
      case IncidentStatus.draft:
        return Colors.grey;
      case IncidentStatus.submitted:
        return Colors.orange;
      case IncidentStatus.approved:
        return Colors.blue;
      case IncidentStatus.underInvestigation:
        return Colors.purple;
      case IncidentStatus.closed:
        return Colors.green;
    }
  }
}
