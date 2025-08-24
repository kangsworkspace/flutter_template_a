import 'package:flutter/material.dart';
import 'package:flutter_template_a/config/routing/router.dart';
import 'config/theme/dark_theme.dart';
import 'config/theme/light_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'FlutterTemplateA',
      theme: AppLightTheme.theme,
      darkTheme: AppDarkTheme.theme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
