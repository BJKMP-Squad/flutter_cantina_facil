import 'package:material_ui/material_ui.dart';

import 'app_color_scheme.dart';

/// Escala tipográfica do Figma (Inter).
///
/// Pesos disponíveis em `assets/fonts`: 400, 500, 600 e 700.
abstract final class AppTypography {
  static const String fontFamily = 'Inter';

  static TextTheme textTheme({required ColorScheme colors}) {
    return TextTheme(
      // Saldo em destaque.
      displaySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 34,
        height: 40 / 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        color: colors.onSurface,
      ),
      // Saudação.
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 26,
        height: 32 / 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        color: colors.onSurface,
      ),
      // Título de seção.
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 20,
        height: 26 / 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: colors.onSurface,
      ),
      // Título de card.
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w700,
        color: colors.onSurface,
      ),
      // Corpo.
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: AppPalette.bodyText,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w400,
        color: AppPalette.bodyText,
      ),
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w400,
        color: AppPalette.bodyText,
      ),
      // Rótulos.
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        color: colors.onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w600,
        color: colors.onSurface,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 11,
        height: 14 / 11,
        fontWeight: FontWeight.w600,
        color: colors.onSurfaceVariant,
      ),
    );
  }
}
