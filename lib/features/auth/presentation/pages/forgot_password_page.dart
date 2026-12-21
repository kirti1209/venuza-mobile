import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../auth_messages.dart';
import '../bloc/forgot_password/forgot_password_bloc.dart';
import '../bloc/forgot_password/forgot_password_event.dart';
import '../bloc/forgot_password/forgot_password_state.dart';
import '../../../../core/presentation/widgets/auth_back_button.dart';
import '../../../../core/presentation/widgets/auth_error_banner.dart';
import '../widgets/auth_form_card.dart';
import '../../../../core/presentation/widgets/auth_primary_button.dart';
import '../../../../core/presentation/widgets/auth_scaffold.dart';
import '../widgets/auth_text_field.dart';

/// Four-step password recovery flow.
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ForgotPasswordBloc>(),
      child: const ForgotPasswordView(),
    );
  }
}

/// Forgot-password layout. Step changes stay in [ForgotPasswordBloc].
class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _identifierController = TextEditingController();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _codeController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgotPasswordBloc, ForgotPasswordState>(
      builder: (context, state) {
        return AuthScaffold(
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
                      semanticsLabel: t.auth.backToLoginSemantics,
                      onPressed: () {
                        if (state.step == ForgotPasswordStep.identify ||
                            state.step == ForgotPasswordStep.done) {
                          context.go(RoutePaths.login);
                          return;
                        }
                        context.read<ForgotPasswordBloc>().add(
                          const ForgotPasswordBackPressed(),
                        );
                      },
                    ),
                    const SizedBox(width: VenuzaSpacing.gutterSm),
                    Expanded(child: _RecoverySteps(step: state.step)),
                  ],
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: switch (state.step) {
                        ForgotPasswordStep.identify => _IdentifyStep(
                          controller: _identifierController,
                          state: state,
                        ),
                        ForgotPasswordStep.verify => _VerifyStep(
                          controller: _codeController,
                          state: state,
                        ),
                        ForgotPasswordStep.reset => _ResetStep(
                          passwordController: _passwordController,
                          confirmController: _confirmController,
                          state: state,
                        ),
                        ForgotPasswordStep.done => const _DoneStep(),
                      },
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

class _RecoverySteps extends StatelessWidget {
  const _RecoverySteps({required this.step});

  final ForgotPasswordStep step;

  @override
  Widget build(BuildContext context) {
    final items = [
      (ForgotPasswordStep.identify, t.auth.recoveryStepFind),
      (ForgotPasswordStep.verify, t.auth.recoveryStepCode),
      (ForgotPasswordStep.reset, t.auth.recoveryStepNew),
      (ForgotPasswordStep.done, t.auth.recoveryStepDone),
    ];
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: VenuzaSpacing.gutterXs,
      runSpacing: VenuzaSpacing.gutterXs,
      children: [
        for (final item in items)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: VenuzaSpacing.gutterSm,
              vertical: VenuzaSpacing.gutterXs,
            ),
            decoration: BoxDecoration(
              color: item.$1 == step
                  ? VenuzaColors.primary
                  : VenuzaColors.surfaceContainerHigh,
              borderRadius: VenuzaRadii.borderFull,
              border: item.$1 == step
                  ? null
                  : Border.all(color: VenuzaColors.outlineVariant),
            ),
            child: Text(
              item.$2,
              style: VenuzaTypography.labelSm.copyWith(
                color: item.$1 == step
                    ? VenuzaColors.onPrimary
                    : VenuzaColors.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

class _IdentifyStep extends StatelessWidget {
  const _IdentifyStep({required this.controller, required this.state});

  final TextEditingController controller;
  final ForgotPasswordState state;

  @override
  Widget build(BuildContext context) {
    return AuthFormCard(
      child: Column(
        children: [
          const _StepMark(
            icon: Icons.key_outlined,
            color: VenuzaColors.primary,
            borderColor: VenuzaColors.primary,
          ),
          const SizedBox(height: VenuzaSpacing.gutterMd),
          Text(
            t.auth.forgotTitle,
            style: VenuzaTypography.headlineLgMobile.copyWith(
              color: VenuzaColors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: VenuzaSpacing.gutterXs),
          Text(
            t.auth.forgotIdentify,
            style: VenuzaTypography.bodyMd.copyWith(
              color: VenuzaColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          if (state.hasFailure) ...[
            const SizedBox(height: VenuzaSpacing.gutterLg),
            AuthErrorBanner(
              message: authFailureMessage(
                state.failure!,
                invalidFallback: t.auth.accountNotFound,
              ),
            ),
          ],
          const SizedBox(height: VenuzaSpacing.gutterLg),
          AuthTextField(
            label: t.auth.identifierLabel,
            controller: controller,
            icon: Icons.alternate_email,
            enabled: !state.isSubmitting,
            errorText: state.identifierError == null
                ? null
                : authFieldErrorMessage(state.identifierError!),
            onChanged: (value) {
              context.read<ForgotPasswordBloc>().add(
                ForgotPasswordIdentifierChanged(value),
              );
            },
          ),
          const SizedBox(height: VenuzaSpacing.gutterLg),
          AuthPrimaryButton(
            label: t.auth.sendRecoveryCode,
            icon: Icons.arrow_forward,
            loading: state.isSubmitting,
            onPressed: () {
              context.read<ForgotPasswordBloc>().add(
                const ForgotPasswordSubmitted(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _VerifyStep extends StatelessWidget {
  const _VerifyStep({required this.controller, required this.state});

  final TextEditingController controller;
  final ForgotPasswordState state;

  @override
  Widget build(BuildContext context) {
    return AuthFormCard(
      child: Column(
        children: [
          const _StepMark(
            icon: Icons.mark_email_read_outlined,
            color: VenuzaColors.secondary,
            borderColor: VenuzaColors.secondary,
          ),
          const SizedBox(height: VenuzaSpacing.gutterMd),
          Text(
            t.auth.forgotCodeTitle,
            style: VenuzaTypography.headlineLgMobile.copyWith(
              color: VenuzaColors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: VenuzaSpacing.gutterXs),
          Text(
            t.auth.forgotCodeBody(identifier: state.identifier),
            style: VenuzaTypography.bodyMd.copyWith(
              color: VenuzaColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          if (state.hasFailure) ...[
            const SizedBox(height: VenuzaSpacing.gutterLg),
            AuthErrorBanner(
              message: authFailureMessage(
                state.failure!,
                invalidFallback: t.auth.invalidRecoveryCode,
              ),
            ),
          ],
          const SizedBox(height: VenuzaSpacing.gutterLg),
          TextField(
            controller: controller,
            enabled: !state.isSubmitting,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            style: VenuzaTypography.titleLg.copyWith(
              color: VenuzaColors.onSurface,
              letterSpacing: VenuzaTypography.authRecoveryTracking,
            ),
            decoration: InputDecoration(
              hintText: t.auth.recoveryCodeLabel,
              errorText: state.codeError == null
                  ? null
                  : authFieldErrorMessage(state.codeError!),
            ),
            onChanged: (value) {
              context.read<ForgotPasswordBloc>().add(
                ForgotPasswordCodeChanged(value),
              );
            },
          ),
          const SizedBox(height: VenuzaSpacing.gutterLg),
          AuthPrimaryButton(
            label: t.auth.verifyCode,
            icon: Icons.arrow_forward,
            loading: state.isSubmitting,
            onPressed: () {
              context.read<ForgotPasswordBloc>().add(
                const ForgotPasswordSubmitted(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ResetStep extends StatelessWidget {
  const _ResetStep({
    required this.passwordController,
    required this.confirmController,
    required this.state,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final ForgotPasswordState state;

  @override
  Widget build(BuildContext context) {
    return AuthFormCard(
      child: Column(
        children: [
          const _StepMark(
            icon: Icons.password,
            color: VenuzaColors.primary,
            borderColor: VenuzaColors.primary,
          ),
          const SizedBox(height: VenuzaSpacing.gutterMd),
          Text(
            t.auth.forgotNewPasswordTitle,
            style: VenuzaTypography.headlineLgMobile.copyWith(
              color: VenuzaColors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: VenuzaSpacing.gutterXs),
          Text(
            t.auth.forgotNewPasswordBody,
            style: VenuzaTypography.bodyMd.copyWith(
              color: VenuzaColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          if (state.hasFailure) ...[
            const SizedBox(height: VenuzaSpacing.gutterLg),
            AuthErrorBanner(
              message: authFailureMessage(
                state.failure!,
                invalidFallback: t.common.errorGeneric,
              ),
            ),
          ],
          const SizedBox(height: VenuzaSpacing.gutterLg),
          AuthTextField(
            label: t.auth.newPasswordLabel,
            controller: passwordController,
            icon: Icons.lock_outline,
            compact: true,
            obscureText: true,
            enabled: !state.isSubmitting,
            errorText: state.passwordError == null
                ? null
                : authFieldErrorMessage(state.passwordError!),
            onChanged: (value) {
              context.read<ForgotPasswordBloc>().add(
                ForgotPasswordNewPasswordChanged(value),
              );
            },
          ),
          const SizedBox(height: VenuzaSpacing.gutterMd),
          AuthTextField(
            label: t.auth.confirmNewPasswordLabel,
            controller: confirmController,
            icon: Icons.verified_user_outlined,
            compact: true,
            obscureText: true,
            enabled: !state.isSubmitting,
            errorText: state.confirmPasswordError == null
                ? null
                : authFieldErrorMessage(state.confirmPasswordError!),
            onChanged: (value) {
              context.read<ForgotPasswordBloc>().add(
                ForgotPasswordConfirmPasswordChanged(value),
              );
            },
          ),
          const SizedBox(height: VenuzaSpacing.gutterLg),
          AuthPrimaryButton(
            label: t.auth.updatePassword,
            icon: Icons.check,
            loading: state.isSubmitting,
            onPressed: () {
              context.read<ForgotPasswordBloc>().add(
                const ForgotPasswordSubmitted(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DoneStep extends StatelessWidget {
  const _DoneStep();

  @override
  Widget build(BuildContext context) {
    return AuthFormCard(
      padding: VenuzaSpacing.gutterXl,
      child: Column(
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
                    Icons.lock_reset,
                    color: VenuzaColors.onAvailableContainer,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: VenuzaSpacing.gutterLg),
          Text(
            t.auth.forgotDoneTitle,
            style: VenuzaTypography.headlineMd.copyWith(
              color: VenuzaColors.onSurface,
            ),
          ),
          const SizedBox(height: VenuzaSpacing.gutterXs),
          Text(
            t.auth.forgotDoneBody,
            style: VenuzaTypography.bodyMd.copyWith(
              color: VenuzaColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: VenuzaSpacing.gutterLg),
          AuthPrimaryButton(
            label: t.auth.backToLogin,
            icon: Icons.arrow_forward,
            onPressed: () => context.go(RoutePaths.login),
          ),
        ],
      ),
    );
  }
}

class _StepMark extends StatelessWidget {
  const _StepMark({
    required this.icon,
    required this.color,
    required this.borderColor,
  });

  final IconData icon;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: VenuzaSpacing.authForgotMark,
      height: VenuzaSpacing.authForgotMark,
      decoration: BoxDecoration(
        color: VenuzaColors.surfaceContainerHigh,
        borderRadius: VenuzaRadii.borderLg,
        border: Border.all(
          color: borderColor.withValues(
            alpha: VenuzaColors.authLogoBorderOpacity,
          ),
        ),
      ),
      child: Icon(icon, color: color, size: VenuzaSpacing.authDisplayIcon),
    );
  }
}
