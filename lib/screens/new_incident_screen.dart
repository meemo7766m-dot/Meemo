import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import '../models/incident_model.dart';
import '../services/app_state.dart';
import '../database/database_service.dart';
import '../utils/constants.dart';

class NewIncidentScreen extends ConsumerStatefulWidget {
  final Incident? incident;
  const NewIncidentScreen({Key? key, this.incident}) : super(key: key);

  @override
  ConsumerState<NewIncidentScreen> createState() => _NewIncidentScreenState();
}

class _NewIncidentScreenState extends ConsumerState<NewIncidentScreen> {
  late TextEditingController locationController;
  late TextEditingController incidentDescriptionController;
  late TextEditingController incidentCauseController;
  late TextEditingController roadConditionController;
  late TextEditingController weatherConditionController;
  
  String selectedIncidentType = 'تصادم';
  String selectedLocality = '';
  double? latitude;
  double? longitude;
  List<Vehicle> vehicles = [];
  List<Driver> drivers = [];
  List<Injury> injuries = [];
  List<String> attachmentPaths = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    locationController = TextEditingController(text: widget.incident?.incidentLocation ?? '');
    incidentDescriptionController = TextEditingController(text: widget.incident?.incidentDescription ?? '');
    incidentCauseController = TextEditingController(text: widget.incident?.incidentCause ?? '');
    roadConditionController = TextEditingController(text: widget.incident?.roadCondition ?? 'جيدة');
    weatherConditionController = TextEditingController(text: widget.incident?.weatherCondition ?? 'صحو');
    
    if (widget.incident != null) {
      selectedIncidentType = widget.incident!.incidentType;
      latitude = widget.incident?.latitude;
      longitude = widget.incident?.longitude;
      vehicles = List.from(widget.incident!.vehicles);
      drivers = List.from(widget.incident!.drivers);
      injuries = List.from(widget.incident!.injuries);
      attachmentPaths = List.from(widget.incident!.attachmentPaths);
    }
    
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }
      
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      setState(() {
        latitude = position.latitude;
        longitude = position.longitude;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في الحصول على الموقع: $e')),
      );
    }
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          attachmentPaths.add(image.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في التقاط الصورة: $e')),
      );
    }
  }

  Future<void> _saveIncident() async {
    if (selectedLocality.isEmpty ||
        locationController.text.isEmpty ||
        incidentDescriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى ملء جميع الحقول المطلوبة')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final currentUser = ref.read(currentUserProvider);
      final db = ref.read(databaseProvider);

      final incident = Incident(
        id: widget.incident?.id,
        incidentDate: DateTime.now(),
        locality: selectedLocality,
        incidentLocation: locationController.text,
        latitude: latitude,
        longitude: longitude,
        incidentType: selectedIncidentType,
        incidentCause: incidentCauseController.text,
        roadCondition: roadConditionController.text,
        weatherCondition: weatherConditionController.text,
        incidentDescription: incidentDescriptionController.text,
        vehicles: vehicles,
        drivers: drivers,
        injuries: injuries,
        attachmentPaths: attachmentPaths,
        officerName: currentUser?.name,
        status: IncidentStatus.submitted,
      );

      await db.addIncident(incident);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم حفظ الحادث بنجاح')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    locationController.dispose();
    incidentDescriptionController.dispose();
    incidentCauseController.dispose();
    roadConditionController.dispose();
    weatherConditionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل حادث جديد'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSectionTitle('معلومات الحادث'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedLocality.isEmpty ? null : selectedLocality,
              decoration: InputDecoration(
                labelText: 'الولاية',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              items: SUDAN_STATES.map((state) {
                return DropdownMenuItem(value: state, child: Text(state));
              }).toList(),
              onChanged: (value) {
                setState(() => selectedLocality = value ?? '');
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: locationController,
              decoration: InputDecoration(
                labelText: 'موقع الحادث',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.location_on),
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),
            if (latitude != null && longitude != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('الموقع: $latitude, $longitude',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedIncidentType,
              decoration: InputDecoration(
                labelText: 'نوع الحادث',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              items: INCIDENT_TYPES.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (value) {
                setState(() => selectedIncidentType = value ?? 'تصادم');
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: incidentDescriptionController,
              decoration: InputDecoration(
                labelText: 'وصف الحادث',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              maxLines: 4,
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('الصور والمرفقات'),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.camera_alt),
                label: const Text('التقط صورة'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
              ),
            ),
            if (attachmentPaths.isNotEmpty) ...[
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: attachmentPaths.length,
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      Image.file(
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () {
                            setState(() => attachmentPaths.removeAt(index));
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.all(4),
                            child: const Icon(Icons.close,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : _saveIncident,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('حفظ الحادث',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: Colors.blue, width: 4)),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        textAlign: TextAlign.right,
      ),
    );
  }
}
