import 'package:flutter/widgets.dart';

import '../../core/config/env_config.dart';
import '../../core/di/injection.dart';
import '../../i18n/strings.g.dart';
import '../app.dart';

/// Initializes bindings, dependency injection, and launches the app.
Future<void> bootstrap({AppEnvironment? environment}) async {
  if (environment != null) {
    EnvConfig.initialize(environment);
  }
  WidgetsFlutterBinding.ensureInitialized();
  await LocaleSettings.useDeviceLocale();
  await configureDependencies();
  runApp(const App());
}
