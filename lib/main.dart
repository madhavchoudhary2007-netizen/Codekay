/// Codekay - Daily Coding Challenge Application
library;

import 'package:flutter/material.dart';
import 'config/firebase_config.dart';
import 'screens/auth_wrapper.dart';

/// Application entry point
///
/// Initializes Flutter bindings and Firebase before launching the app.
/// This ensures all necessary services are ready before the UI is displayed.
void main() async {
  // Ensure Flutter is properly initialized before async operations
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase services
  await FirebaseConfig.initialize();

  // Launch the application
  runApp(const CodekayApp());
}

/// Root application widget
///
/// Configures the MaterialApp with theme settings and sets up
/// the initial navigation structure using [AuthWrapper].
class CodekayApp extends StatelessWidget {
  /// Creates the root application widget
  const CodekayApp({super.key, this.home = const AuthWrapper()});

  /// First screen shown; replaceable in tests.
  final Widget home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application title shown in task switcher
      title: 'Codekay',

      // Visual theme configuration
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),

      // Disable debug banner in development mode
      debugShowCheckedModeBanner: false,

      home: home,
    );
  }
}
