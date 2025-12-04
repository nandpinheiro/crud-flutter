import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    // If you're targeting web, run `flutterfire configure` to generate
    // `lib/firebase_options.dart` and then initialize with options:
    // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (e) {
    // Initialization may fail on web if options are not provided; continue in-memory.
    // Print to console for debugging.
    // ignore: avoid_print
    print('Firebase initialization failed or skipped: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anotações',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB84BA8)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
