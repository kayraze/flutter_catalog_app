import 'package:flutter/material.dart';

import 'data/sample_products.dart';
import 'screens/catalog_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.light;

  void _switchTheme() {
    setState(() {
      if (_mode == ThemeMode.light) {
        _mode = ThemeMode.dark;
      } else {
        _mode = ThemeMode.light;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const seed = Colors.teal;

    return MaterialApp(
      title: 'Campus Shop',
      debugShowCheckedModeBanner: false,
      themeMode: _mode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      home: CatalogPage(
        items: sampleProducts,
        isDark: _mode == ThemeMode.dark,
        onToggleTheme: _switchTheme,
      ),
    );
  }
}
