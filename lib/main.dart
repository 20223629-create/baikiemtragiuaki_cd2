import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/news_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/about_screen.dart';
import 'screens/settings_screen.dart';

void main() => runApp(
  ChangeNotifierProvider(
    create: (_) => NewsProvider(),
    child: const MyNewsApp(),
  ),
);

class MyNewsApp extends StatefulWidget {
  const MyNewsApp({super.key});
  @override
  State<MyNewsApp> createState() => _MyNewsAppState();
}

class _MyNewsAppState extends State<MyNewsApp> {
  ThemeMode _themeMode = ThemeMode.light;
  void toggleTheme(bool isDark) => setState(() => _themeMode = isDark ? ThemeMode.dark : ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo, brightness: Brightness.light),
      darkTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo, brightness: Brightness.dark),
      themeMode: _themeMode,
      routes: {
        '/': (context) => WelcomeScreen(onThemeChanged: toggleTheme, isDark: _themeMode == ThemeMode.dark),
        '/about': (context) => const AboutScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}