import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';

/// Six-digit OTP entry matching the phone-verification reference.
class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _nodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      AppConstants.otpLength,
      (index) => TextEditingController(
        text: index < widget.value.length ? widget.value[index] : '',
      ),
    );
    _nodes = List.generate(AppConstants.otpLength, (_) => FocusNode());
  }

  @override
  void didUpdateWidget(covariant OtpInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      for (var i = 0; i < AppConstants.otpLength; i++) {
        final next = i < widget.value.length ? widget.value[i] : '';
        if (_controllers[i].text != next) {
          _controllers[i].text = next;
        }
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _emit() {
    widget.onChanged(_controllers.map((controller) => controller.text).join());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < AppConstants.otpLength; i++) ...[
          if (i > 0) const SizedBox(width: VenuzaSpacing.gutterSm),
          Expanded(
            child: Semantics(
              label: otpDigitSemantics(i),
              textField: true,
              child: TextField(
                controller: _controllers[i],
                focusNode: _nodes[i],
                enabled: widget.enabled,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                maxLength: AppConstants.otpDigitLength,
                style: VenuzaTypography.titleLg.copyWith(
                  color: VenuzaColors.onSurface,
                  fontFeatures: VenuzaTypography.monoMd.fontFeatures,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  counterText: '',
                  filled: true,
                  fillColor: VenuzaColors.surfaceContainerLowest,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: VenuzaSpacing.gutterMd,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: VenuzaRadii.borderMd,
                    borderSide: BorderSide(
                      color: _controllers[i].text.isNotEmpty
                          ? VenuzaColors.primary
                          : VenuzaColors.outlineVariant,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: VenuzaRadii.borderMd,
                    borderSide: BorderSide(
                      color: _controllers[i].text.isNotEmpty
                          ? VenuzaColors.primary
                          : VenuzaColors.outlineVariant,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: VenuzaRadii.borderMd,
                    borderSide: const BorderSide(
                      color: VenuzaColors.primary,
                      width: VenuzaSpacing.hairline * 2,
                    ),
                  ),
                ),
                onChanged: (value) {
                  if (value.isNotEmpty && i < AppConstants.otpLength - 1) {
                    _nodes[i + 1].requestFocus();
                  }
                  if (value.isEmpty && i > 0) {
                    _nodes[i - 1].requestFocus();
                  }
                  _emit();
                  setState(() {});
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Accessible label helper for a single OTP cell.
String otpDigitSemantics(int index) =>
    t.auth.otpDigitLabel(index: '${index + 1}');
