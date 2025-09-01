import 'package:flutter/material.dart';
import 'config/app_config.dart';
import 'routing/app_router.dart';
import 'ui/core/themes/app_theme.dart';

void main() {
  AppConfig.init(const AppConfig(flavor: AppFlavor.dev, baseUrl: 'http://localhost:3000'));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Flutter (Dev)',
      theme: AppTheme.light,
      onGenerateRoute: generateRoute,
      initialRoute: Routes.home,
    );
  }
}
