import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/features/splash/domain/use_cases/initialize_splash_use_case.dart';

void main() {
  test('returns success after the requested minimum duration', () async {
    const useCase = InitializeSplashUseCase();

    final result = await useCase(minimumDuration: Duration.zero);

    expect(result.isSuccess, isTrue);
  });
}
