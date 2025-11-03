import 'package:flutter/material.dart';
import 'login.dart';
import 'dashboard.dart';
import 'profil.dart';

void main() {
  runApp(SinabungApp());
}

class SinabungApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sinabung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF146C43), // hijau tua
          secondary: Color(0xFFD1A054), // emas
          surface: Color(0xFFF5F5F5),
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        fontFamily: 'Sans-serif',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/dashboard': (context) => DashboardPage(),
        '/profil': (context) => ProfilPage(),
      },
    );
  }
}
