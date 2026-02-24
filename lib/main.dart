import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'security_provider.dart';
import 'models.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_wrapper.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SecurityProvider(),
      child: const SecureSphereApp(),
    ),
  );
}

class SecureSphereApp extends StatelessWidget {
  const SecureSphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SecureSphere Lite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF00E5FF), // Cyan neon
        scaffoldBackgroundColor: const Color(0xFF0A0E14),
        cardColor: const Color(0xFF161B22),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E5FF),
          secondary: Color(0xFFFF00E5), // Magenta neon
          surface: Color(0xFF161B22),
          error: Color(0xFFFF3D00),
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0E14),
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final security = Provider.of<SecurityProvider>(context);
    
    if (security.currentUser == null) {
      return const LoginScreen();
    }
    
    return const DashboardWrapper();
  }
}
