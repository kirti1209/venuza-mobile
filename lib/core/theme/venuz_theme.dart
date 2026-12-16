import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'venuz_colors.dart';
import 'venuz_radii.dart';
import 'venuz_seat_colors.dart';
import 'venuz_typography.dart';

/// Assembles Venuza [ThemeData] from design-freeze tokens.
///
/// Dark-first: prefer [ThemeMode.dark] as the app default.
abstract final class VenuzaTheme {
  static ThemeData get dark {
    final colorScheme = VenuzaColors.darkColorScheme;
    final textTheme = VenuzaTypography.textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: VenuzaColors.background,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      extensions: const [VenuzaSeatColors.dark],
      appBarTheme: AppBarTheme(
        backgroundColor: VenuzaColors.background,
        foregroundColor: VenuzaColors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: VenuzaTypography.titleLg.copyWith(
          color: VenuzaColors.onSurface,
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
        shape: const Border(
          bottom: BorderSide(color: VenuzaColors.outlineVariant),
        ),
      ),
      cardTheme: CardThemeData(
        color: VenuzaColors.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: VenuzaRadii.borderLg,
          side: const BorderSide(color: VenuzaColors.outlineVariant),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: VenuzaColors.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: VenuzaColors.surfaceContainerHigh,
        selectedColor: VenuzaColors.primary,
        disabledColor: VenuzaColors.unavailable,
        labelStyle: VenuzaTypography.labelMd.copyWith(
          color: VenuzaColors.onSurfaceVariant,
        ),
        secondaryLabelStyle: VenuzaTypography.labelMd.copyWith(
          color: VenuzaColors.onPrimary,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderFull),
        side: BorderSide.none,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: VenuzaColors.primary,
          foregroundColor: VenuzaColors.onPrimary,
          disabledBackgroundColor: VenuzaColors.unavailable,
          disabledForegroundColor: VenuzaColors.onUnavailable,
          textStyle: VenuzaTypography.labelLg,
          elevation: 0,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderMd),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: VenuzaColors.onSurface,
          backgroundColor: VenuzaColors.surfaceContainerHigh,
          disabledForegroundColor: VenuzaColors.onUnavailable,
          textStyle: VenuzaTypography.labelLg,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: VenuzaColors.outlineVariant),
          shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderMd),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: VenuzaColors.primary,
          textStyle: VenuzaTypography.labelMd,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: VenuzaColors.secondary,
          foregroundColor: VenuzaColors.onSecondary,
          textStyle: VenuzaTypography.labelLg,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderMd),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VenuzaColors.surfaceContainerLowest,
        hintStyle: VenuzaTypography.bodyMd.copyWith(
          color: VenuzaColors.outline,
        ),
        labelStyle: VenuzaTypography.bodyMd.copyWith(
          color: VenuzaColors.onSurfaceVariant,
        ),
        errorStyle: VenuzaTypography.bodySm.copyWith(color: VenuzaColors.error),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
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
          borderSide: const BorderSide(color: VenuzaColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: VenuzaRadii.borderMd,
          borderSide: const BorderSide(color: VenuzaColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: VenuzaRadii.borderMd,
          borderSide: const BorderSide(color: VenuzaColors.error, width: 2),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: VenuzaColors.bottomNavBackground,
        selectedItemColor: VenuzaColors.primary,
        unselectedItemColor: VenuzaColors.onSurfaceVariant,
        selectedLabelStyle: VenuzaTypography.labelSm.copyWith(
          color: VenuzaColors.primary,
        ),
        unselectedLabelStyle: VenuzaTypography.labelSm.copyWith(
          color: VenuzaColors.onSurfaceVariant,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: VenuzaColors.surfaceContainerHigh,
        modalBackgroundColor: VenuzaColors.surfaceContainerHigh,
        modalBarrierColor: VenuzaColors.scrim,
        shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.sheetTop),
        showDragHandle: true,
        dragHandleColor: VenuzaColors.outlineVariant,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: VenuzaColors.surfaceContainerHigh,
        titleTextStyle: VenuzaTypography.headlineMd.copyWith(
          color: VenuzaColors.onSurface,
        ),
        contentTextStyle: VenuzaTypography.bodyMd.copyWith(
          color: VenuzaColors.onSurfaceVariant,
        ),
        shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderXl),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: VenuzaColors.surfaceContainerHighest,
        contentTextStyle: VenuzaTypography.bodyMd.copyWith(
          color: VenuzaColors.onSurface,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderMd),
      ),
      iconTheme: const IconThemeData(color: VenuzaColors.onSurface, size: 20),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: VenuzaColors.primary,
      ),
      splashFactory: InkRipple.splashFactory,
    );
  }

  /// Light palette is not defined in the design freeze.
  /// Mirrors [dark] until a light handoff exists; app defaults to [ThemeMode.dark].
  static ThemeData get light => dark;
}
