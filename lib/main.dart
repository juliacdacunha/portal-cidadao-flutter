import 'package:flutter/material.dart';
import 'themes/app_theme.dart';
import 'views/home_view.dart';

void main() {
  runApp(const PortalCidadaoApp());
}

class PortalCidadaoApp extends StatelessWidget {
  const PortalCidadaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Cidadão',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeView(),
    );
  }
}