// import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remarket/pages/splash_page.dart';

void main() {
  runApp(const ReMarketApp());
}

class ReMarketApp extends StatelessWidget {
  const ReMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Re Market',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF145A35),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF145A35),
        ),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}
