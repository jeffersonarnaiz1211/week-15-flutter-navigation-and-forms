import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color purple = Color(0xFF5A3EBA);
  static const Color field = Color(0xFFEAEAEA);
  static const Color grey = Color(0xFF7A7A7A);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purple).copyWith(
        primary: AppColors.purple,
        onPrimary: Colors.white,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.white,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.purple,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
