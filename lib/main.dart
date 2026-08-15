import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const NaviraApp());
}

class NaviraApp extends StatelessWidget {
  const NaviraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navira Spices & Coffee',
      debugShowCheckedModeBanner: false,
      theme: NaviraTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}

class NaviraTheme {
  // Brand Colors (from design spec)
  static const Color surface = Color(0xFFFFF8F6);
  static const Color surfaceDim = Color(0xFFE9D6D2);
  static const Color surfaceContainer = Color(0xFFFDEAE5);
  static const Color surfaceContainerHigh = Color(0xFFF8E4E0);
  static const Color surfaceContainerLow = Color(0xFFFFF0ED);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerHighest = Color(0xFFF2DEDA);
  static const Color onSurface = Color(0xFF231917);
  static const Color onSurfaceVariant = Color(0xFF4F4442);
  static const Color primary = Color(0xFF000000);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF261815);
  static const Color onPrimaryContainer = Color(0xFF957F7A);
  static const Color primaryFixed = Color(0xFFF8DDD7);
  static const Color primaryFixedDim = Color(0xFFDBC1BB);
  static const Color secondaryContainer = Color(0xFFE6E2DC);
  static const Color outlineVariant = Color(0xFFD2C3C0);
  static const Color outline = Color(0xFF817472);
  static const Color tertiaryContainer = Color(0xFF2F1500);
  static const Color onTertiaryContainer = Color(0xFFB27643);
  static const Color surfaceTint = Color(0xFF6E5A55);
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);

  // Accent: Rich Honey Caramel
  static const Color caramel = Color(0xFFB87A3D);
  static const Color caramelDark = Color(0xFF8F5B29);
  // Status: Organic Forest Green
  static const Color forestGreen = Color(0xFF2E4A35);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.light(
        surface: surface,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: Color(0xFF605E5A),
        onSecondary: onPrimary,
        secondaryContainer: secondaryContainer,
        tertiary: Color(0xFF000000),
        tertiaryContainer: tertiaryContainer,
        onTertiaryContainer: onTertiaryContainer,
        error: error,
        onError: onError,
        outline: outline,
        outlineVariant: outlineVariant,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.sourceSerif4(
          fontSize: 48, fontWeight: FontWeight.w700,
          letterSpacing: -0.96, height: 1.167, color: primary,
        ),
        headlineLarge: GoogleFonts.sourceSerif4(
          fontSize: 32, fontWeight: FontWeight.w600,
          height: 1.25, color: primary,
        ),
        headlineMedium: GoogleFonts.sourceSerif4(
          fontSize: 24, fontWeight: FontWeight.w600,
          height: 1.333, color: primary,
        ),
        headlineSmall: GoogleFonts.sourceSerif4(
          fontSize: 20, fontWeight: FontWeight.w600,
          height: 1.4, color: primary,
        ),
        bodyLarge: GoogleFonts.hankenGrotesk(
          fontSize: 18, fontWeight: FontWeight.w400,
          height: 1.556, color: onSurface,
        ),
        bodyMedium: GoogleFonts.hankenGrotesk(
          fontSize: 16, fontWeight: FontWeight.w400,
          height: 1.5, color: onSurface,
        ),
        bodySmall: GoogleFonts.hankenGrotesk(
          fontSize: 14, fontWeight: FontWeight.w400,
          height: 1.429, color: onSurface,
        ),
        labelMedium: GoogleFonts.hankenGrotesk(
          fontSize: 12, fontWeight: FontWeight.w600,
          letterSpacing: 0.6, height: 1.333, color: onSurface,
        ),
        labelSmall: GoogleFonts.hankenGrotesk(
          fontSize: 11, fontWeight: FontWeight.w500,
          height: 1.45, color: onSurface,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface.withOpacity(0.85),
        elevation: 0,
        shadowColor: Colors.black12,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.sourceSerif4(
          fontSize: 16, fontWeight: FontWeight.w600,
          letterSpacing: 2.0, color: primary,
        ),
        iconTheme: const IconThemeData(color: onSurfaceVariant),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
