import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/new_incident_screen.dart';
import 'screens/incidents_list_screen.dart';
import 'screens/incident_detail_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/archive_screen.dart';
import 'models/incident_model.dart';
import 'services/app_state.dart';
import 'database/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final db = DatabaseService();
  await db.init();
  
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);

    return MaterialApp(
      title: 'نظام أورنيك 8 - إدارة حوادث المرور',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo',
        useMaterial3: true,
      ),
      home: currentUser == null ? const LoginScreen() : const HomeScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/new_incident': (context) => const NewIncidentScreen(),
        '/incidents_list': (context) => const IncidentsListScreen(),
        '/incident_detail': (context) => const IncidentDetailScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/archive': (context) => const ArchiveScreen(),
      },
    );
  }
}

class User {
  final String id;
  final String name;
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.role,
  });
}

enum UserRole { trafficOfficer, supervisor, investigator, admin }

enum IncidentStatus { draft, submitted, approved, underInvestigation, closed, archived }
