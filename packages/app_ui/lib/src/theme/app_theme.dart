import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

/// {@template app_theme}
/// Theme for the app.
/// {@endtemplate}
class AppTheme {
  /// {@macro app_theme}
  const AppTheme();

  /// Light theme
  ThemeData get light {
    return FlexThemeData.light(
      scheme: FlexScheme.blackWhite,
      subThemesData: const FlexSubThemesData(
        inputDecoratorRadius: 8,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        inputDecoratorBorderWidth: 1,

        elevatedButtonRadius: 8,
      ),
    );
  }
}
