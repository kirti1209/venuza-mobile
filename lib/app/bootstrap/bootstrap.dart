import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import '../../core/config/env_config.dart';
import '../../core/di/injection.dart';
import '../../i18n/strings.g.dart';
import '../app.dart';

/// Initializes bindings, dependency injection, and launches the app.
Future<void> bootstrap({AppEnvironment? environment}) async {
  if (environment != null) {
    EnvConfig.initialize(environment);
  } else if (!EnvConfig.isConfigured) {
    throw StateError(
      'APP_ENV must be explicitly set to dev, staging, or prod, '
      'or launch via lib/main_dev.dart / main_staging.dart / main_prod.dart.',
    );
  }
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await LocaleSettings.useDeviceLocale();
  await configureDependencies();
  runApp(const App());
}
