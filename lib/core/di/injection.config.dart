// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/onboarding/data/onboarding_completion_reader_impl.dart'
    as _i619;
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart'
    as _i452;
import '../../features/onboarding/domain/repositories/onboarding_repository.dart'
    as _i430;
import '../../features/onboarding/domain/use_cases/check_onboarding_status_use_case.dart'
    as _i790;
import '../../features/onboarding/domain/use_cases/complete_onboarding_use_case.dart'
    as _i799;
import '../../features/onboarding/presentation/bloc/onboarding_bloc.dart'
    as _i792;
import '../../features/splash/domain/use_cases/initialize_splash_use_case.dart'
    as _i615;
import '../../features/splash/presentation/bloc/splash_bloc.dart' as _i442;
import '../config/app_config.dart' as _i650;
import '../router/app_router.dart' as _i81;
import '../router/onboarding_completion_reader.dart' as _i20;
import '../storage/secure_storage_service.dart' as _i666;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.factory<_i615.InitializeSplashUseCase>(
      () => const _i615.InitializeSplashUseCase(),
    );
    gh.lazySingleton<_i650.AppConfig>(() => registerModule.appConfig);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(gh<_i650.AppConfig>()),
    );
    gh.lazySingleton<_i666.SecureStorageService>(
      () => _i666.SecureStorageServiceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i430.OnboardingRepository>(
      () => _i452.OnboardingRepositoryImpl(gh<_i666.SecureStorageService>()),
    );
    gh.factory<_i790.CheckOnboardingStatusUseCase>(
      () =>
          _i790.CheckOnboardingStatusUseCase(gh<_i430.OnboardingRepository>()),
    );
    gh.factory<_i799.CompleteOnboardingUseCase>(
      () => _i799.CompleteOnboardingUseCase(gh<_i430.OnboardingRepository>()),
    );
    gh.lazySingleton<_i20.OnboardingCompletionReader>(
      () => _i619.OnboardingCompletionReaderImpl(
        gh<_i790.CheckOnboardingStatusUseCase>(),
      ),
    );
    gh.factory<_i792.OnboardingBloc>(
      () => _i792.OnboardingBloc(
        gh<_i790.CheckOnboardingStatusUseCase>(),
        gh<_i799.CompleteOnboardingUseCase>(),
      ),
    );
    gh.factory<_i442.SplashBloc>(
      () => _i442.SplashBloc(
        gh<_i615.InitializeSplashUseCase>(),
        gh<_i790.CheckOnboardingStatusUseCase>(),
      ),
    );
    gh.lazySingleton<_i81.AppRouter>(
      () => _i81.AppRouter(gh<_i20.OnboardingCompletionReader>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
