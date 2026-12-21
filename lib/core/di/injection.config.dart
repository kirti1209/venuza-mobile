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

import '../../features/auth/data/auth_session_reader_impl.dart' as _i982;
import '../../features/auth/data/data_sources/auth_local_data_source.dart'
    as _i606;
import '../../features/auth/data/data_sources/auth_remote_data_source.dart'
    as _i25;
import '../../features/auth/data/data_sources/demo_auth_data_source.dart'
    as _i805;
import '../../features/auth/data/pending_registration_reader_impl.dart'
    as _i736;
import '../../features/auth/data/pending_registration_secrets.dart' as _i883;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/use_cases/check_auth_status_use_case.dart'
    as _i873;
import '../../features/auth/domain/use_cases/get_current_session_use_case.dart'
    as _i761;
import '../../features/auth/domain/use_cases/get_pending_registration_use_case.dart'
    as _i663;
import '../../features/auth/domain/use_cases/login_use_case.dart' as _i1038;
import '../../features/auth/domain/use_cases/logout_use_case.dart' as _i698;
import '../../features/auth/domain/use_cases/register_account_use_case.dart'
    as _i461;
import '../../features/auth/domain/use_cases/request_password_reset_use_case.dart'
    as _i77;
import '../../features/auth/domain/use_cases/resend_phone_otp_use_case.dart'
    as _i745;
import '../../features/auth/domain/use_cases/reset_password_use_case.dart'
    as _i169;
import '../../features/auth/domain/use_cases/sign_in_with_provider_use_case.dart'
    as _i110;
import '../../features/auth/domain/use_cases/verify_password_reset_code_use_case.dart'
    as _i851;
import '../../features/auth/domain/use_cases/verify_phone_otp_use_case.dart'
    as _i922;
import '../../features/auth/presentation/bloc/forgot_password/forgot_password_bloc.dart'
    as _i1055;
import '../../features/auth/presentation/bloc/login/login_bloc.dart' as _i208;
import '../../features/auth/presentation/bloc/phone_verification/phone_verification_bloc.dart'
    as _i595;
import '../../features/auth/presentation/bloc/registration/registration_bloc.dart'
    as _i498;
import '../../features/location/data/data_sources/location_local_data_source.dart'
    as _i135;
import '../../features/location/data/data_sources/location_permission_gateway.dart'
    as _i1029;
import '../../features/location/data/location_setup_reader_impl.dart' as _i262;
import '../../features/location/data/repositories/location_repository_impl.dart'
    as _i115;
import '../../features/location/domain/repositories/location_repository.dart'
    as _i332;
import '../../features/location/domain/use_cases/check_location_setup_use_case.dart'
    as _i535;
import '../../features/location/domain/use_cases/complete_location_setup_use_case.dart'
    as _i991;
import '../../features/location/domain/use_cases/request_location_permission_use_case.dart'
    as _i310;
import '../../features/location/presentation/bloc/location_permission_bloc.dart'
    as _i20;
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
import '../router/auth_session_reader.dart' as _i32;
import '../router/location_setup_reader.dart' as _i481;
import '../router/onboarding_completion_reader.dart' as _i20;
import '../router/pending_registration_reader.dart' as _i993;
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
    gh.lazySingleton<_i883.PendingRegistrationSecrets>(
      () => _i883.PendingRegistrationSecrets(),
    );
    gh.lazySingleton<_i1029.LocationPermissionGateway>(
      () => _i1029.LocationPermissionGatewayImpl(),
    );
    gh.lazySingleton<_i666.SecureStorageService>(
      () => _i666.SecureStorageServiceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i606.AuthLocalDataSource>(
      () => _i606.AuthLocalDataSourceImpl(gh<_i666.SecureStorageService>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i650.AppConfig>(),
        gh<_i666.SecureStorageService>(),
      ),
    );
    gh.lazySingleton<_i805.DemoAuthDataSource>(
      () => _i805.DemoAuthDataSourceImpl(
        gh<_i606.AuthLocalDataSource>(),
        gh<_i650.AppConfig>(),
      ),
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
    gh.lazySingleton<_i135.LocationLocalDataSource>(
      () => _i135.LocationLocalDataSourceImpl(gh<_i666.SecureStorageService>()),
    );
    gh.lazySingleton<_i25.AuthRemoteDataSource>(
      () => _i25.AuthRemoteDataSourceImpl(gh<_i361.Dio>()),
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
    gh.lazySingleton<_i332.LocationRepository>(
      () => _i115.LocationRepositoryImpl(
        gh<_i135.LocationLocalDataSource>(),
        gh<_i1029.LocationPermissionGateway>(),
      ),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(
        gh<_i25.AuthRemoteDataSource>(),
        gh<_i805.DemoAuthDataSource>(),
        gh<_i606.AuthLocalDataSource>(),
        gh<_i883.PendingRegistrationSecrets>(),
      ),
    );
    gh.factory<_i698.LogoutUseCase>(
      () => _i698.LogoutUseCase(
        gh<_i787.AuthRepository>(),
        gh<_i332.LocationRepository>(),
      ),
    );
    gh.factory<_i535.CheckLocationSetupUseCase>(
      () => _i535.CheckLocationSetupUseCase(gh<_i332.LocationRepository>()),
    );
    gh.factory<_i991.CompleteLocationSetupUseCase>(
      () => _i991.CompleteLocationSetupUseCase(gh<_i332.LocationRepository>()),
    );
    gh.factory<_i310.RequestLocationPermissionUseCase>(
      () => _i310.RequestLocationPermissionUseCase(
        gh<_i332.LocationRepository>(),
      ),
    );
    gh.lazySingleton<_i481.LocationSetupReader>(
      () =>
          _i262.LocationSetupReaderImpl(gh<_i535.CheckLocationSetupUseCase>()),
    );
    gh.factory<_i873.CheckAuthStatusUseCase>(
      () => _i873.CheckAuthStatusUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i761.GetCurrentSessionUseCase>(
      () => _i761.GetCurrentSessionUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i663.GetPendingRegistrationUseCase>(
      () => _i663.GetPendingRegistrationUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i1038.LoginUseCase>(
      () => _i1038.LoginUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i461.RegisterAccountUseCase>(
      () => _i461.RegisterAccountUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i77.RequestPasswordResetUseCase>(
      () => _i77.RequestPasswordResetUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i745.ResendPhoneOtpUseCase>(
      () => _i745.ResendPhoneOtpUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i169.ResetPasswordUseCase>(
      () => _i169.ResetPasswordUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i110.SignInWithProviderUseCase>(
      () => _i110.SignInWithProviderUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i851.VerifyPasswordResetCodeUseCase>(
      () => _i851.VerifyPasswordResetCodeUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i922.VerifyPhoneOtpUseCase>(
      () => _i922.VerifyPhoneOtpUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i20.LocationPermissionBloc>(
      () => _i20.LocationPermissionBloc(
        gh<_i310.RequestLocationPermissionUseCase>(),
        gh<_i991.CompleteLocationSetupUseCase>(),
      ),
    );
    gh.factory<_i1055.ForgotPasswordBloc>(
      () => _i1055.ForgotPasswordBloc(
        gh<_i77.RequestPasswordResetUseCase>(),
        gh<_i851.VerifyPasswordResetCodeUseCase>(),
        gh<_i169.ResetPasswordUseCase>(),
      ),
    );
    gh.factory<_i595.PhoneVerificationBloc>(
      () => _i595.PhoneVerificationBloc(
        gh<_i663.GetPendingRegistrationUseCase>(),
        gh<_i922.VerifyPhoneOtpUseCase>(),
        gh<_i745.ResendPhoneOtpUseCase>(),
      ),
    );
    gh.factory<_i442.SplashBloc>(
      () => _i442.SplashBloc(
        gh<_i615.InitializeSplashUseCase>(),
        gh<_i790.CheckOnboardingStatusUseCase>(),
        gh<_i873.CheckAuthStatusUseCase>(),
        gh<_i535.CheckLocationSetupUseCase>(),
      ),
    );
    gh.factory<_i208.LoginBloc>(
      () => _i208.LoginBloc(
        gh<_i1038.LoginUseCase>(),
        gh<_i110.SignInWithProviderUseCase>(),
      ),
    );
    gh.lazySingleton<_i993.PendingRegistrationReader>(
      () => _i736.PendingRegistrationReaderImpl(
        gh<_i663.GetPendingRegistrationUseCase>(),
      ),
    );
    gh.factory<_i498.RegistrationBloc>(
      () => _i498.RegistrationBloc(gh<_i461.RegisterAccountUseCase>()),
    );
    gh.lazySingleton<_i32.AuthSessionReader>(
      () => _i982.AuthSessionReaderImpl(gh<_i873.CheckAuthStatusUseCase>()),
    );
    gh.lazySingleton<_i81.AppRouter>(
      () => _i81.AppRouter(
        gh<_i20.OnboardingCompletionReader>(),
        gh<_i32.AuthSessionReader>(),
        gh<_i481.LocationSetupReader>(),
        gh<_i993.PendingRegistrationReader>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
