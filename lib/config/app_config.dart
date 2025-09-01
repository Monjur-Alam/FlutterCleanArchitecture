enum AppFlavor { dev, staging, prod }

class AppConfig {
  final AppFlavor flavor;
  final String baseUrl;

  const AppConfig({required this.flavor, required this.baseUrl});

  static late AppConfig instance;

  static void init(AppConfig config) {
    instance = config;
  }
}
