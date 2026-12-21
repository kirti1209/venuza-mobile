import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../auth_messages.dart';
import '../bloc/phone_verification/phone_verification_bloc.dart';
import '../bloc/phone_verification/phone_verification_event.dart';
import '../bloc/phone_verification/phone_verification_state.dart';
import '../../../../core/presentation/widgets/auth_back_button.dart';
import '../../../../core/presentation/widgets/auth_error_banner.dart';
import '../widgets/auth_form_card.dart';
import '../../../../core/presentation/widgets/auth_primary_button.dart';
import '../../../../core/presentation/widgets/auth_scaffold.dart';
import '../widgets/auth_step_progress.dart';
import '../widgets/otp_input.dart';

/// Phone verification screen, step 2 of 2.
class PhoneVerificationPage extends StatelessWidget {
  const PhoneVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<PhoneVerificationBloc>()..add(const PhoneVerificationStarted()),
      child: const PhoneVerificationView(),
    );
  }
}

/// Phone verification layout. OTP rules stay in [PhoneVerificationBloc].
class PhoneVerificationView extends StatefulWidget {
  const PhoneVerificationView({super.key});

  @override
  State<PhoneVerificationView> createState() => _PhoneVerificationViewState();
}

class _PhoneVerificationViewState extends State<PhoneVerificationView> {
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PhoneVerificationBloc, PhoneVerificationState>(
      listenWhen: (previous, current) => previous.phone != current.phone,
      listener: (context, state) {
        if (_phoneController.text != state.phone) {
          _phoneController.text = state.phone;
        }
      },
      builder: (context, state) {
        return AuthScaffold(
          primaryGlow: false,
          secondaryGlow: true,
          glowWidth: VenuzaSpacing.authGlowRegisterWidth,
          glowHeight: VenuzaSpacing.authGlowRegisterHeight,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              VenuzaSpacing.pageMargin,
              VenuzaSpacing.gutterLg,
              VenuzaSpacing.pageMargin,
              VenuzaSpacing.gutterLg,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    AuthBackButton(
                      semanticsLabel: t.auth.backToRegisterSemantics,
                      onPressed: () => context.go(RoutePaths.register),
                    ),
                  ],
                ),
                const SizedBox(height: VenuzaSpacing.gutterSm),
                const AuthStepProgress(currentStep: 2),
                Expanded(
                  child: state.isLoading
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CircularProgressIndicator(),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              Text(
                                t.auth.loadingOtp,
                                style: VenuzaTypography.bodyMd.copyWith(
                                  color: VenuzaColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        )
                      : state.isVerified
                      ? _VerifiedPanel(
                          onContinue: () =>
                              context.go(RoutePaths.locationPermission),
                        )
                      : SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: VenuzaSpacing.gutterXl,
                            ),
                            child: Column(
                              children: [
                                const _OtpEmblem(),
                                const SizedBox(height: VenuzaSpacing.gutterMd),
                                Text(
                                  t.auth.otpEyebrow,
                                  style: VenuzaTypography.labelSm.copyWith(
                                    color: VenuzaColors.secondary,
                                    letterSpacing:
                                        VenuzaTypography.authEyebrowTracking,
                                  ),
                                ),
                                const SizedBox(height: VenuzaSpacing.gutterXs),
                                Text(
                                  t.auth.otpTitle,
                                  style: VenuzaTypography.headlineLgMobile
                                      .copyWith(color: VenuzaColors.onSurface),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: VenuzaSpacing.gutterXs),
                                Text.rich(
                                  TextSpan(
                                    style: VenuzaTypography.bodyMd.copyWith(
                                      color: VenuzaColors.onSurfaceVariant,
                                    ),
                                    children: [
                                      TextSpan(text: t.auth.otpSubtitleLead),
                                      TextSpan(
                                        text: state.displayPhone,
                                        style: VenuzaTypography.monoMd.copyWith(
                                          color: VenuzaColors.onSurface,
                                        ),
                                      ),
                                      TextSpan(text: t.auth.otpSubtitleTail),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: VenuzaSpacing.gutterLg),
                                AuthFormCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: _CountryCodeField(
                                              value: state.countryDialCode,
                                              enabled: !state.isSubmitting,
                                              onChanged: (value) {
                                                context
                                                    .read<
                                                      PhoneVerificationBloc
                                                    >()
                                                    .add(
                                                      PhoneVerificationCountryChanged(
                                                        value,
                                                      ),
                                                    );
                                              },
                                            ),
                                          ),
                                          const SizedBox(
                                            width: VenuzaSpacing.gutterSm,
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: TextField(
                                              controller: _phoneController,
                                              enabled: !state.isSubmitting,
                                              keyboardType: TextInputType.phone,
                                              style: VenuzaTypography.monoMd
                                                  .copyWith(
                                                    color:
                                                        VenuzaColors.onSurface,
                                                  ),
                                              decoration: InputDecoration(
                                                hintText: t.auth.phoneHint,
                                              ),
                                              onChanged: (value) {
                                                context
                                                    .read<
                                                      PhoneVerificationBloc
                                                    >()
                                                    .add(
                                                      PhoneVerificationPhoneChanged(
                                                        value,
                                                      ),
                                                    );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (state.phoneError != null) ...[
                                        const SizedBox(
                                          height: VenuzaSpacing.gutterXs,
                                        ),
                                        Text(
                                          authFieldErrorMessage(
                                            state.phoneError!,
                                          ),
                                          style: VenuzaTypography.bodySm
                                              .copyWith(
                                                color: VenuzaColors.error,
                                              ),
                                        ),
                                      ],
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterMd,
                                      ),
                                      Text(
                                        t.auth.otpLabel,
                                        style: VenuzaTypography.labelMd
                                            .copyWith(
                                              color:
                                                  VenuzaColors.onSurfaceVariant,
                                            ),
                                      ),
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterSm,
                                      ),
                                      OtpInput(
                                        value: state.otp,
                                        enabled: !state.isSubmitting,
                                        onChanged: (value) {
                                          context
                                              .read<PhoneVerificationBloc>()
                                              .add(
                                                PhoneVerificationOtpChanged(
                                                  value,
                                                ),
                                              );
                                        },
                                      ),
                                      if (state.otpError != null) ...[
                                        const SizedBox(
                                          height: VenuzaSpacing.gutterXs,
                                        ),
                                        Text(
                                          authFieldErrorMessage(
                                            state.otpError!,
                                          ),
                                          style: VenuzaTypography.bodySm
                                              .copyWith(
                                                color: VenuzaColors.error,
                                              ),
                                        ),
                                      ],
                                      if (state.requiresPassword) ...[
                                        const SizedBox(
                                          height: VenuzaSpacing.gutterMd,
                                        ),
                                        Text(
                                          t.auth.otpPasswordHint,
                                          style: VenuzaTypography.bodySm
                                              .copyWith(
                                                color: VenuzaColors
                                                    .onSurfaceVariant,
                                              ),
                                        ),
                                        const SizedBox(
                                          height: VenuzaSpacing.gutterSm,
                                        ),
                                        TextField(
                                          obscureText: true,
                                          enabled: !state.isSubmitting,
                                          style: VenuzaTypography.bodyMd
                                              .copyWith(
                                                color: VenuzaColors.onSurface,
                                              ),
                                          decoration: InputDecoration(
                                            hintText: t.auth.passwordHint,
                                            labelText: t.auth.passwordLabel,
                                          ),
                                          onChanged: (value) {
                                            context
                                                .read<PhoneVerificationBloc>()
                                                .add(
                                                  PhoneVerificationPasswordChanged(
                                                    value,
                                                  ),
                                                );
                                          },
                                        ),
                                        if (state.passwordError != null) ...[
                                          const SizedBox(
                                            height: VenuzaSpacing.gutterXs,
                                          ),
                                          Text(
                                            authFieldErrorMessage(
                                              state.passwordError!,
                                            ),
                                            style: VenuzaTypography.bodySm
                                                .copyWith(
                                                  color: VenuzaColors.error,
                                                ),
                                          ),
                                        ],
                                      ],
                                      if (state.hasFailure) ...[
                                        const SizedBox(
                                          height: VenuzaSpacing.gutterMd,
                                        ),
                                        AuthErrorBanner(
                                          message: authFailureMessage(
                                            state.failure!,
                                            invalidFallback: t.auth.invalidOtp,
                                          ),
                                        ),
                                      ],
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterMd,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              t.auth.otpDidNotReceive,
                                              style: VenuzaTypography.bodySm
                                                  .copyWith(
                                                    color: VenuzaColors
                                                        .onSurfaceVariant,
                                                  ),
                                            ),
                                          ),
                                          if (state.canResend)
                                            TextButton(
                                              onPressed: () {
                                                context
                                                    .read<
                                                      PhoneVerificationBloc
                                                    >()
                                                    .add(
                                                      const PhoneVerificationResendPressed(),
                                                    );
                                              },
                                              child: Text(t.auth.otpResend),
                                            )
                                          else
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal:
                                                        VenuzaSpacing.gutterSm,
                                                    vertical:
                                                        VenuzaSpacing.gutterXs,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: VenuzaColors
                                                    .surfaceContainer,
                                                borderRadius:
                                                    VenuzaRadii.borderFull,
                                                border: Border.all(
                                                  color: VenuzaColors
                                                      .outlineVariant,
                                                ),
                                              ),
                                              child: Text(
                                                t.auth.otpResendIn(
                                                  time: formatCountdown(
                                                    state.resendSeconds,
                                                  ),
                                                ),
                                                style: VenuzaTypography.monoSm
                                                    .copyWith(
                                                      color: VenuzaColors
                                                          .secondary,
                                                    ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterMd,
                                      ),
                                      AuthPrimaryButton(
                                        label: t.auth.otpVerify,
                                        icon: Icons.verified,
                                        loading: state.isSubmitting,
                                        onPressed: () {
                                          context
                                              .read<PhoneVerificationBloc>()
                                              .add(
                                                const PhoneVerificationSubmitted(),
                                              );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OtpEmblem extends StatelessWidget {
  const _OtpEmblem();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: VenuzaSpacing.authOtpRing,
      height: VenuzaSpacing.authOtpRing,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: VenuzaColors.authOtpRing),
            ),
          ),
          Container(
            width: VenuzaSpacing.authOtpMark,
            height: VenuzaSpacing.authOtpMark,
            decoration: BoxDecoration(
              color: VenuzaColors.surfaceContainerLow,
              borderRadius: VenuzaRadii.borderLg,
              border: Border.all(color: VenuzaColors.authSecondaryBorder),
            ),
            child: const Icon(
              Icons.sms_outlined,
              color: VenuzaColors.secondary,
              size: VenuzaSpacing.authDisplayIcon,
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryCodeField extends StatelessWidget {
  const _CountryCodeField({
    required this.value,
    required this.onChanged,
    required this.enabled,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      onChanged: enabled
          ? (next) {
              if (next != null) {
                onChanged(next);
              }
            }
          : null,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.symmetric(
          horizontal: VenuzaSpacing.gutterSm,
          vertical: VenuzaSpacing.gutterSm,
        ),
      ),
      items: [
        DropdownMenuItem(
          value: AppConstants.defaultCountryDialCode,
          child: Text(
            t.auth.countryIn,
            overflow: TextOverflow.ellipsis,
            style: VenuzaTypography.monoMd,
          ),
        ),
        DropdownMenuItem(
          value: AppConstants.usCountryDialCode,
          child: Text(
            t.auth.countryUs,
            overflow: TextOverflow.ellipsis,
            style: VenuzaTypography.monoMd,
          ),
        ),
        DropdownMenuItem(
          value: AppConstants.ukCountryDialCode,
          child: Text(
            t.auth.countryUk,
            overflow: TextOverflow.ellipsis,
            style: VenuzaTypography.monoMd,
          ),
        ),
      ],
    );
  }
}

class _VerifiedPanel extends StatelessWidget {
  const _VerifiedPanel({required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AuthFormCard(
        padding: VenuzaSpacing.gutterXl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: VenuzaSpacing.authOtpRing,
              height: VenuzaSpacing.authOtpRing,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: VenuzaColors.authSuccessGlow,
                    ),
                  ),
                  Container(
                    width: VenuzaSpacing.authSuccessMark,
                    height: VenuzaSpacing.authSuccessMark,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: VenuzaColors.availableContainer,
                      border: Border.all(color: VenuzaColors.authSuccessBorder),
                    ),
                    child: const Icon(
                      Icons.verified,
                      color: VenuzaColors.onAvailableContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: VenuzaSpacing.gutterLg),
            Text(
              t.auth.otpVerifiedTitle,
              style: VenuzaTypography.headlineMd.copyWith(
                color: VenuzaColors.onSurface,
              ),
            ),
            const SizedBox(height: VenuzaSpacing.gutterXs),
            Text(
              t.auth.otpVerifiedBody,
              style: VenuzaTypography.bodyMd.copyWith(
                color: VenuzaColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: VenuzaSpacing.gutterLg),
            AuthPrimaryButton(
              label: t.auth.otpContinue,
              icon: Icons.arrow_forward,
              onPressed: onContinue,
            ),
          ],
        ),
      ),
    );
  }
}
