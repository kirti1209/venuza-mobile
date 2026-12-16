import 'app/bootstrap/bootstrap.dart';
import 'core/config/env_config.dart';

Future<void> main() => bootstrap(environment: AppEnvironment.staging);
