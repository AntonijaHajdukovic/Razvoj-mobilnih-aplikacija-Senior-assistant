import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:senior_assistant/screens/home_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/notification_service.dart';
import 'services/storage_service.dart';
import 'models/user_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('hr_HR', null);

  runApp(const SeniorAssistantApp());
}

class SeniorAssistantApp extends StatefulWidget {
  const SeniorAssistantApp({super.key});

  @override
  State<SeniorAssistantApp> createState() => _SeniorAssistantAppState();
}

class _SeniorAssistantAppState extends State<SeniorAssistantApp> {

  UserData? savedUser;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    initApp();
  }

  Future<void> initApp() async {
    await NotificationService.init();
    await StorageService.init();
    savedUser = await StorageService.loadUserData();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Senior Assistant',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 18),
          bodyLarge: TextStyle(fontSize: 20),
        ),
      ),
      home: savedUser == null
          ? const WelcomeScreen()
          : HomeScreen(userData: savedUser!),
    );
  }
}



