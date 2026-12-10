import 'dart:developer';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/features/notifications/controllers/notifications_utils.dart';
import 'package:librrr_management/data/data_sources/local_data/db_main_functions.dart';
import 'package:librrr_management/splash/src_splash.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

// feature-first architecture is used in this project
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await clearDataFromDB();
  await dbInitialize();
  await initializeNotifications();
  runApp( const ProviderScope(child: MyApp()));
  log('main is completed');
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
