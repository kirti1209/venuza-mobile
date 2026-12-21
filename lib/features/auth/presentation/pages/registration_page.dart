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
import '../bloc/registration/registration_bloc.dart';
import '../bloc/registration/registration_event.dart';
import '../bloc/registration/registration_state.dart';
import '../../../../core/presentation/widgets/auth_back_button.dart';
import '../../../../core/presentation/widgets/auth_error_banner.dart';
import '../widgets/auth_form_card.dart';
import '../../../../core/presentation/widgets/auth_primary_button.dart';
import '../../../../core/presentation/widgets/auth_scaffold.dart';
import '../widgets/auth_step_progress.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/password_strength_meter.dart';

/// Account creation screen, step 1 of 2.
class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RegistrationBloc>(),
      child: const RegistrationView(),
    );
  }
}

/// Registration layout. Validation stays in [RegistrationBloc].
class RegistrationView extends StatefulWidget {
  const RegistrationView({super.key});

  @override
  State<RegistrationView> createState() => _RegistrationViewState();
}

class _RegistrationViewState extends State<RegistrationView> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegistrationBloc, RegistrationState>(
      listenWhen: (previous, current) =>
          previous.status != current.status && current.isSuccess,
      listener: (context, state) {
        context.go(RoutePaths.verifyPhone);
      },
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
                      onPressed: () => context.go(RoutePaths.login),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: VenuzaSpacing.gutterSm,
                        vertical: VenuzaSpacing.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: VenuzaColors.surfaceContainerLow,
                        borderRadius: VenuzaRadii.borderFull,
                        border: Border.all(
                          color: VenuzaColors.outlineVariant,
                          width: VenuzaSpacing.hairline,
                        ),
                      ),
                      child: Text(
                        t.auth.stepLabel(current: '1', total: '2'),
                        style: VenuzaTypography.labelSm.copyWith(
                          color: VenuzaColors.secondary,
                          letterSpacing: VenuzaTypography.authEyebrowTracking,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: VenuzaSpacing.gutterSm),
                const AuthStepProgress(currentStep: 1),
                const SizedBox(height: VenuzaSpacing.gutterLg),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: VenuzaSpacing.authRegisterMark,
                              height: VenuzaSpacing.authRegisterMark,
                              decoration: BoxDecoration(
                                color: VenuzaColors.surfaceContainerHigh,
                                borderRadius: VenuzaRadii.borderLg,
                                border: Border.all(
                                  color: VenuzaColors.authLogoBorder,
                                  width: VenuzaSpacing.hairline,
                                ),
                              ),
                              child: const Icon(
                                Icons.person_add_alt_1,
                                color: VenuzaColors.primary,
                                size: VenuzaSpacing.gutterXl,
                              ),
                            ),
                            const SizedBox(width: VenuzaSpacing.gutterMd),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t.auth.registerTitle,
                                    style: VenuzaTypography.headlineLgMobile
                                        .copyWith(
                                          color: VenuzaColors.onSurface,
                                        ),
                                  ),
                                  Text(
                                    t.auth.registerSubtitle,
                                    style: VenuzaTypography.bodySm.copyWith(
                                      color: VenuzaColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
                        AuthFormCard(
                          child: Column(
                            children: [
                              AuthTextField(
                                label: t.auth.fullNameLabel,
                                hint: t.auth.fullNameHint,
                                controller: _nameController,
                                icon: Icons.person_outline,
                                compact: true,
                                enabled: !state.isSubmitting,
                                errorText: state.fullNameError == null
                                    ? null
                                    : authFieldErrorMessage(
                                        state.fullNameError!,
                                      ),
                                onChanged: (value) {
                                  context.read<RegistrationBloc>().add(
                                    RegistrationFullNameChanged(value),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthTextField(
                                label: t.auth.emailLabel,
                                hint: t.auth.emailHint,
                                controller: _emailController,
                                icon: Icons.mail_outline,
                                compact: true,
                                keyboardType: TextInputType.emailAddress,
                                enabled: !state.isSubmitting,
                                errorText: state.emailError == null
                                    ? null
                                    : authFieldErrorMessage(state.emailError!),
                                onChanged: (value) {
                                  context.read<RegistrationBloc>().add(
                                    RegistrationEmailChanged(value),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthTextField(
                                label: t.auth.phoneLabel,
                                hint: t.auth.phoneHint,
                                controller: _phoneController,
                                icon: Icons.call_outlined,
                                compact: true,
                                useMono: true,
                                keyboardType: TextInputType.phone,
                                enabled: !state.isSubmitting,
                                errorText: state.phoneError == null
                                    ? null
                                    : authFieldErrorMessage(state.phoneError!),
                                onChanged: (value) {
                                  context.read<RegistrationBloc>().add(
                                    RegistrationPhoneChanged(value),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthTextField(
                                label: t.auth.passwordLabel,
                                hint: t.auth.passwordMinHint,
                                controller: _passwordController,
                                icon: Icons.lock_outline,
                                compact: true,
                                obscureText: true,
                                enabled: !state.isSubmitting,
                                errorText: state.passwordError == null
                                    ? null
                                    : authFieldErrorMessage(
                                        state.passwordError!,
                                      ),
                                onChanged: (value) {
                                  context.read<RegistrationBloc>().add(
                                    RegistrationPasswordChanged(value),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthTextField(
                                label: t.auth.confirmPasswordLabel,
                                hint: t.auth.confirmPasswordHint,
                                controller: _confirmController,
                                icon: Icons.verified_user_outlined,
                                compact: true,
                                obscureText: true,
                                enabled: !state.isSubmitting,
                                errorText: state.confirmPasswordError == null
                                    ? null
                                    : authFieldErrorMessage(
                                        state.confirmPasswordError!,
                                      ),
                                onChanged: (value) {
                                  context.read<RegistrationBloc>().add(
                                    RegistrationConfirmPasswordChanged(value),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              PasswordStrengthMeter(
                                strength: state.passwordStrength,
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              _TermsRow(
                                accepted: state.acceptedTerms,
                                errorText: state.termsError == null
                                    ? null
                                    : authFieldErrorMessage(state.termsError!),
                                onToggle: () {
                                  context.read<RegistrationBloc>().add(
                                    const RegistrationTermsToggled(),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthPrimaryButton(
                                label: t.auth.createAccount,
                                icon: Icons.arrow_forward,
                                loading: state.isSubmitting,
                                onPressed: () {
                                  context.read<RegistrationBloc>().add(
                                    const RegistrationSubmitted(),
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
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: VenuzaSpacing.gutterSm,
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        t.auth.alreadyHaveAccount,
                        style: VenuzaTypography.bodySm.copyWith(
                          color: VenuzaColors.onSurfaceVariant,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(RoutePaths.login),
                        child: Text(
                          t.auth.signIn,
                          style: VenuzaTypography.labelMd.copyWith(
                            color: VenuzaColors.primary,
                          ),
                        ),
                      ),
                    ],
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

class _TermsRow extends StatelessWidget {
  const _TermsRow({
    required this.accepted,
    required this.onToggle,
    this.errorText,
  });

  final bool accepted;
  final VoidCallback onToggle;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onToggle,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: VenuzaSpacing.minTapTarget,
                height: VenuzaSpacing.minTapTarget,
                child: Checkbox(
                  value: accepted,
                  onChanged: (_) => onToggle(),
                  activeColor: VenuzaColors.primary,
                  checkColor: VenuzaColors.onPrimary,
                  side: const BorderSide(color: VenuzaColors.outlineVariant),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: VenuzaSpacing.gutterMd),
                  child: Text.rich(
                    TextSpan(
                      style: VenuzaTypography.bodySm.copyWith(
                        color: VenuzaColors.onSurfaceVariant,
                      ),
                      children: [
                        TextSpan(text: t.auth.termsPrefix),
                        TextSpan(text: t.auth.termsOfService),
                        TextSpan(text: t.auth.termsAnd),
                        TextSpan(text: t.auth.privacyPolicy),
                        TextSpan(text: t.auth.termsSuffix),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorText != null)
          Text(
            errorText!,
            style: VenuzaTypography.bodySm.copyWith(color: VenuzaColors.error),
          ),
      ],
    );
  }
}
