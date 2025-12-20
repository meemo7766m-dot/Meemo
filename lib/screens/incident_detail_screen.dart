import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/incident_model.dart';
import '../services/pdf_service.dart';

class IncidentDetailScreen extends ConsumerWidget {
  const IncidentDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incident =
        ModalRoute.of(context)!.settings.arguments as Incident?;

    if (incident == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل الحادث')),
        body: const Center(
          child: Text('الحادث غير متوفر'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الحادث'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard('الرقم', incident.ornickNumber),
            _buildInfoCard('النوع', incident.incidentType),
            _buildInfoCard('الموقع', incident.incidentLocation),
            _buildInfoCard('الحالة', incident.status.toString().split('.').last),
            const SizedBox(height: 16),
            _buildSectionTitle('الوصف'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(incident.incidentDescription),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('المركبات'),
            if (incident.vehicles.isEmpty)
              const Text('لا توجد مركبات')
            else
              ...incident.vehicles.map((v) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('اللوحة: ${v.plateNumber}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text('النوع: ${v.vehicleType}'),
                      Text('اللون: ${v.color}'),
                    ],
                  ),
                ),
              )),
            const SizedBox(height: 24),
            if (incident.injuries.isNotEmpty) ...[
              _buildSectionTitle('المصابون'),
              ...incident.injuries.map((i) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('الاسم: ${i.name}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text('العمر: ${i.age}'),
                      Text('نوع الإصابة: ${i.injuryType}'),
                    ],
                  ),
                ),
              )),
              const SizedBox(height: 24),
            ],
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  PdfService.generateIncidentPDF(incident);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم إنشاء ملف PDF')),
                  );
                },
                icon: const Icon(Icons.print),
                label: const Text('تحميل كـ PDF'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text(label, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: Colors.blue, width: 4)),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
