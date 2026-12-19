import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';

abstract class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness b) {
    final isDark = b == Brightness.dark;

    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.brandGreen,
          brightness: b,
        ).copyWith(
          primary: c.primary,
          onPrimary: c.onPrimary,
          primaryContainer: c.primarySoft,
          onPrimaryContainer: c.primary,
          secondary: AppColors.accentOrange,
          onSecondary: const Color(0xFF17201C),
          surface: c.surface,
          onSurface: c.text,
          onSurfaceVariant: c.textMuted,
          surfaceContainerLowest: c.surface,
          surfaceContainerLow: c.background,
          error: c.danger,
          onError: c.onPrimary,
          outline: c.border,
          outlineVariant: c.divider,
        );

    TextStyle s(
      double size,
      FontWeight w,
      Color color, {
      double? h,
      double ls = 0,
    }) => TextStyle(
      fontFamily: 'PlusJakartaSans',
      fontFamilyFallback: const ['NotoSansKhmer'],
      fontSize: size,
      fontWeight: w,
      color: color,
      height: h,
      letterSpacing: ls,
    );

    final textTheme = TextTheme(
      displaySmall: s(
        30,
        FontWeight.w800,
        c.text,
        h: 1.2,
        ls: -0.6,
      ), // headline
      headlineSmall: s(24, FontWeight.w800, c.text, h: 1.25), // product name
      titleLarge: s(
        18,
        FontWeight.w700,
        c.text,
        h: 1.3,
      ), // screen / section title
      titleMedium: s(15, FontWeight.w700, c.text, h: 1.3), // item title
      titleSmall: s(14, FontWeight.w700, c.text, h: 1.35), // label
      bodyLarge: s(15, FontWeight.w500, c.text, h: 1.5),
      bodyMedium: s(14, FontWeight.w500, c.textMuted, h: 1.35),
      bodySmall: s(12, FontWeight.w500, c.textMuted, h: 1.35), // caption
      labelLarge: s(16, FontWeight.w700, c.onPrimary, h: 1.2), // button
      labelMedium: s(14, FontWeight.w700, c.text),
      labelSmall: s(10, FontWeight.w700, c.tagBlueText, ls: 0.2), // tag
    );

    OutlineInputBorder pill([Color? color]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(999),
      borderSide: color == null
          ? BorderSide.none
          : BorderSide(color: color, width: 2),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      extensions: [c],
      fontFamily: 'PlusJakartaSans',
      fontFamilyFallback: const ['NotoSansKhmer'],
      scaffoldBackgroundColor: c.background,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: c.text, size: 22),

      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: c.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 17,
        ),
        hintStyle: textTheme.bodyLarge!.copyWith(color: c.textMuted),
        prefixIconColor: c.textMuted,
        suffixIconColor: c.textMuted,
        border: pill(),
        enabledBorder: pill(),
        disabledBorder: pill(),
        focusedBorder: pill(c.primary),
        errorBorder: pill(c.danger),
        focusedErrorBorder: pill(c.danger),
        errorStyle: textTheme.bodySmall!.copyWith(
          color: c.danger,
          fontSize: 13,
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.primary,
          foregroundColor: c.onPrimary,
          disabledBackgroundColor: c.border,
          disabledForegroundColor: c.textMuted,
          minimumSize: const Size(64, 56),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: c.surface,
          foregroundColor: c.text,
          minimumSize: const Size(64, 56),
          shape: const StadiumBorder(),
          side: BorderSide.none,
          textStyle: textTheme.labelLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.primary,
          textStyle: textTheme.titleSmall,
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: c.surface,
        selectedColor: c.primary,
        labelStyle: textTheme.bodyMedium!.copyWith(color: c.text),
        secondaryLabelStyle: textTheme.titleSmall!.copyWith(color: c.onPrimary),
        side: BorderSide.none,
        shape: const StadiumBorder(),
        showCheckmark: false,
      ),

      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: c.border,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.text,
        contentTextStyle: textTheme.titleSmall!.copyWith(color: c.background),
        actionTextColor: AppColors.accentOrange,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      dividerTheme: DividerThemeData(color: c.divider, thickness: 1, space: 1),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.primary,
        linearTrackColor: c.primarySoft,
        circularTrackColor: c.primarySoft,
      ),

      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (st) => st.contains(WidgetState.selected) ? c.primary : c.iconMuted,
        ),
      ),

      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith(
          (st) => st.contains(WidgetState.selected) ? c.primary : c.border,
        ),
        thumbColor: WidgetStatePropertyAll(c.surface),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    );
  }
}
