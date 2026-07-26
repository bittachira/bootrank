import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const BootRankApp());
}

class BootRankApp extends StatelessWidget {
  const BootRankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BootRank',
      theme: AppTheme.lightTheme,
darkTheme: AppTheme.darkTheme,
themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}