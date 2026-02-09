import 'package:flutter/material.dart';
import 'theme/app_theme.dart'; // ajuste o caminho se necessário
import 'screens/home_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Diagnóstico',
      theme: AppTheme.light(),
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}