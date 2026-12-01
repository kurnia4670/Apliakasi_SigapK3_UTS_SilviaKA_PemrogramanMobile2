import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screens/splach_screen.dart';
void main() => runApp(const SigapApp());
class SigapApp extends StatelessWidget {
  const SigapApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIGAP K3',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}