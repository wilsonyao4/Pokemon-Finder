import 'package:flutter/material.dart';

import 'config/pokemon_palette.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const HAUMonstersApp());
}

class HAUMonstersApp extends StatelessWidget {
  const HAUMonstersApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: PokemonPalette.red,
      brightness: Brightness.light,
    ).copyWith(
      secondary: PokemonPalette.blue,
      tertiary: PokemonPalette.yellow,
      error: const Color(0xFFD32F2F),
    );

    return MaterialApp(
      title: 'HAUMonsters',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: PokemonPalette.cream,
        cardTheme: CardThemeData(
          elevation: 3,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: PokemonPalette.borderBlue.withAlpha(110),
              width: 1.2,
            ),
          ),
        ),
        listTileTheme: ListTileThemeData(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withAlpha(242),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: PokemonPalette.borderBlue.withAlpha(140),
              width: 1.2,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: PokemonPalette.borderBlue.withAlpha(130),
              width: 1.2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: PokemonPalette.red,
              width: 1.6,
            ),
          ),
          floatingLabelStyle: TextStyle(color: PokemonPalette.red),
          prefixIconColor: PokemonPalette.blue,
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: PokemonPalette.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            side: BorderSide(
              color: PokemonPalette.borderBlue.withAlpha(180),
              width: 1.4,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: PokemonPalette.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: PokemonPalette.blue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}
