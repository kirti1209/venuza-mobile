import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';

/// Labeled authentication field with a leading icon.
class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    this.hint,
    this.errorText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.trailing,
    this.enabled = true,
    this.useMono = false,
    this.compact = false,
    this.trailingLabel,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final String? hint;
  final String? errorText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? trailing;
  final bool enabled;
  final bool useMono;
  final bool compact;
  final Widget? trailingLabel;

  @override
  Widget build(BuildContext context) {
    final textStyle =
        (useMono ? VenuzaTypography.monoMd : VenuzaTypography.bodyMd).copyWith(
          color: VenuzaColors.onSurface,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: VenuzaTypography.labelMd.copyWith(
                  color: VenuzaColors.onSurfaceVariant,
                ),
              ),
            ),
            ?trailingLabel,
          ],
        ),
        const SizedBox(height: VenuzaSpacing.gutterXs),
        TextField(
          controller: controller,
          enabled: enabled,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          style: textStyle,
          cursorColor: VenuzaColors.primary,
          decoration: InputDecoration(
            hintText: hint,
            errorText: errorText,
            prefixIcon: Icon(
              icon,
              size: VenuzaSpacing.authIcon,
              color: VenuzaColors.outline,
            ),
            suffixIcon: trailing,
            contentPadding: EdgeInsets.symmetric(
              horizontal: VenuzaSpacing.gutterMd,
              vertical: compact
                  ? VenuzaSpacing.gutterSm
                  : VenuzaSpacing.gutterMd,
            ),
            filled: true,
            fillColor: VenuzaColors.surfaceContainerLowest,
            border: OutlineInputBorder(
              borderRadius: VenuzaRadii.borderMd,
              borderSide: const BorderSide(color: VenuzaColors.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: VenuzaRadii.borderMd,
              borderSide: const BorderSide(color: VenuzaColors.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: VenuzaRadii.borderMd,
              borderSide: const BorderSide(
                color: VenuzaColors.primary,
                width: VenuzaSpacing.hairline * 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
