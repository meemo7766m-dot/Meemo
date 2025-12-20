import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_state.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool enableNotifications = true;
  bool enableGPS = true;
  bool enableDataBackup = true;
  String language = 'العربية';

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (currentUser != null)
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.blue.withOpacity(0.1),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.blue,
                      child: Text(
                        currentUser.name[0],
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      currentUser.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      currentUser.role.toString().split('.').last,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            _buildSectionTitle('التفضيلات'),
            _buildSwitchTile(
              'تفعيل الإشعارات',
              enableNotifications,
              (value) => setState(() => enableNotifications = value),
            ),
            _buildSwitchTile(
              'تفعيل GPS',
              enableGPS,
              (value) => setState(() => enableGPS = value),
            ),
            _buildSwitchTile(
              'النسخ الاحتياطي التلقائي',
              enableDataBackup,
              (value) => setState(() => enableDataBackup = value),
            ),
            const SizedBox(height: 16),
            _buildSectionTitle('اللغة'),
            _buildLanguageTile(),
            const SizedBox(height: 16),
            _buildSectionTitle('عن التطبيق'),
            _buildInfoTile('إصدار التطبيق', '1.0.0'),
            _buildInfoTile('الشركة المطورة', 'نظام أورنيك الرقمي'),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(currentUserProvider.notifier).state = null;
                    Navigator.of(context).pushReplacementNamed('/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      width: double.infinity,
      color: Colors.grey[100],
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSwitchTile(
      String title, bool value, Function(bool) onChanged) {
    return ListTile(
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildLanguageTile() {
    return ListTile(
      title: const Text('اللغة'),
      trailing: DropdownButton<String>(
        value: language,
        items: const [
          DropdownMenuItem(value: 'العربية', child: Text('العربية')),
          DropdownMenuItem(value: 'English', child: Text('English')),
        ],
        onChanged: (value) {
          setState(() => language = value ?? 'العربية');
        },
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return ListTile(
      title: Text(label),
      trailing: Text(
        value,
        style: TextStyle(color: Colors.grey[600]),
      ),
    );
  }
}
