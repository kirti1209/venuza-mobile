import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../auth_messages.dart';
import '../bloc/login/login_bloc.dart';
import '../bloc/login/login_event.dart';
import '../bloc/login/login_state.dart';
import '../../../../core/presentation/widgets/auth_error_banner.dart';
import '../widgets/auth_form_card.dart';
import '../../../../core/presentation/widgets/auth_primary_button.dart';
import '../../../../core/presentation/widgets/auth_scaffold.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/login_hero_card.dart';
import '../widgets/social_auth_button.dart';

/// Sign-in screen shown after onboarding.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginBloc>(),
      child: const LoginView(),
    );
  }
}

/// Login layout. Validation and sign-in stay in [LoginBloc].
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginState>(
      listenWhen: (previous, current) =>
          previous.status != current.status && current.isSuccess,
      listener: (context, state) {
        context.go(RoutePaths.locationPermission);
      },
      builder: (context, state) {
        return AuthScaffold(
          secondaryGlow: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              VenuzaSpacing.pageMargin,
              VenuzaSpacing.gutterLg,
              VenuzaSpacing.pageMargin,
              VenuzaSpacing.gutterLg,
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: VenuzaSpacing.gutterMd),
                        const LoginHeroCard(),
                        if (state.hasFailure) ...[
                          const SizedBox(height: VenuzaSpacing.gutterLg),
                          AuthErrorBanner(
                            message: authFailureMessage(
                              state.failure!,
                              invalidFallback: t.auth.invalidCredentials,
                            ),
                          ),
                        ],
                        const SizedBox(height: VenuzaSpacing.gutterLg),
                        AuthFormCard(
                          child: Column(
                            children: [
                              AuthTextField(
                                label: t.auth.identifierLabel,
                                hint: t.auth.identifierHint,
                                controller: _identifierController,
                                icon: Icons.alternate_email,
                                enabled: !state.isSubmitting,
                                textInputAction: TextInputAction.next,
                                errorText: state.identifierError == null
                                    ? null
                                    : authFieldErrorMessage(
                                        state.identifierError!,
                                      ),
                                onChanged: (value) {
                                  context.read<LoginBloc>().add(
                                    LoginIdentifierChanged(value),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthTextField(
                                label: t.auth.passwordLabel,
                                hint: t.auth.passwordHint,
                                controller: _passwordController,
                                icon: Icons.lock_outline,
                                obscureText: state.obscurePassword,
                                enabled: !state.isSubmitting,
                                textInputAction: TextInputAction.done,
                                errorText: state.passwordError == null
                                    ? null
                                    : authFieldErrorMessage(
                                        state.passwordError!,
                                      ),
                                trailingLabel: TextButton(
                                  onPressed: state.isSubmitting
                                      ? null
                                      : () => context.go(
                                          RoutePaths.forgotPassword,
                                        ),
                                  child: Text(
                                    t.auth.forgotPassword,
                                    style: VenuzaTypography.labelSm.copyWith(
                                      color: VenuzaColors.secondary,
                                    ),
                                  ),
                                ),
                                trailing: IconButton(
                                  tooltip: t.auth.togglePasswordVisibility,
                                  onPressed: () {
                                    context.read<LoginBloc>().add(
                                      const LoginPasswordVisibilityToggled(),
                                    );
                                  },
                                  icon: Icon(
                                    state.obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: VenuzaSpacing.authIcon,
                                    color: VenuzaColors.onSurfaceVariant,
                                  ),
                                ),
                                onChanged: (value) {
                                  context.read<LoginBloc>().add(
                                    LoginPasswordChanged(value),
                                  );
                                },
                                onSubmitted: (_) {
                                  context.read<LoginBloc>().add(
                                    const LoginSubmitted(),
                                  );
                                },
                              ),
                              const SizedBox(height: VenuzaSpacing.gutterMd),
                              AuthPrimaryButton(
                                label: t.auth.continueAction,
                                icon: Icons.arrow_forward,
                                loading: state.isSubmitting,
                                onPressed: () {
                                  context.read<LoginBloc>().add(
                                    const LoginSubmitted(),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: VenuzaSpacing.gutterLg),
                        Row(
                          children: [
                            const Expanded(
                              child: Divider(
                                color: VenuzaColors.outlineVariant,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: VenuzaSpacing.gutterMd,
                              ),
                              child: Text(
                                t.auth.orContinueWith,
                                style: VenuzaTypography.labelSm.copyWith(
                                  color: VenuzaColors.outline,
                                  letterSpacing:
                                      VenuzaTypography.authEyebrowTracking,
                                ),
                              ),
                            ),
                            const Expanded(
                              child: Divider(
                                color: VenuzaColors.outlineVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: VenuzaSpacing.gutterLg),
                        Text(
                          t.auth.socialUnavailable,
                          textAlign: TextAlign.center,
                          style: VenuzaTypography.bodySm.copyWith(
                            color: VenuzaColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: VenuzaSpacing.gutterMd),
                        Row(
                          children: [
                            Expanded(
                              child: SocialAuthButton(
                                label: t.auth.google,
                                icon: Icons.vpn_key_outlined,
                                iconColor: VenuzaColors.secondary,
                                onPressed: null,
                              ),
                            ),
                            const SizedBox(width: VenuzaSpacing.gutterMd),
                            Expanded(
                              child: SocialAuthButton(
                                label: t.auth.apple,
                                icon: Icons.phone_iphone,
                                iconColor: VenuzaColors.onSurface,
                                onPressed: null,
                              ),
                            ),
                          ],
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
                        t.auth.newToVenuza,
                        style: VenuzaTypography.bodySm.copyWith(
                          color: VenuzaColors.onSurfaceVariant,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(RoutePaths.register),
                        child: Text(
                          t.auth.createAccount,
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
