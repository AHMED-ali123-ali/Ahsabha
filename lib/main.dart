import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const EhsebhaApp());
}

class EhsebhaApp extends StatelessWidget {
  const EhsebhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'احسبها',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
