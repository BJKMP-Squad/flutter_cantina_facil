import 'package:material_ui/material_ui.dart';

/// Tokens crus do design (Figma `PI5 - Cantina Facil`, tema claro).
///
/// Nenhuma cor deve ser escrita fora deste arquivo ou do
/// [AppSemanticColors]. Componentes leem do `Theme.of(context)`.
abstract final class AppPalette {
  // Marca / primário
  static const Color primary = Color(0xFF63191C);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFF5E5D6);
  static const Color onPrimaryContainer = Color(0xFF351719);

  // Secundário (texto de apoio)
  static const Color secondary = Color(0xFF594039);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFF5E5D6);
  static const Color onSecondaryContainer = Color(0xFF422924);

  // Acento / progresso
  static const Color tertiary = Color(0xFFB4863B);
  static const Color onTertiary = Color(0xFF351719);
  static const Color tertiaryContainer = Color(0xFFEBD9B7);
  static const Color onTertiaryContainer = Color(0xFF422924);

  // Erro / alerta de saldo baixo
  static const Color error = Color(0xFF832C22);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFF2DEDA);
  static const Color onErrorContainer = Color(0xFF4A1410);

  // Superfícies
  static const Color scaffold = Color(0xFFF3E8D5);
  static const Color surface = Color(0xFFFFFCF6);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFFAF5EC);
  static const Color surfaceContainer = Color(0xFFF6EFE3);
  static const Color surfaceContainerHigh = Color(0xFFF5E5D6);
  static const Color surfaceContainerHighest = Color(0xFFEBD9B7);

  // Texto / contorno
  static const Color onSurface = Color(0xFF351719);
  static const Color onSurfaceVariant = Color(0xFF594039);
  static const Color bodyText = Color(0xFF422924);
  static const Color outline = Color(0xFFDFD1BB);
  static const Color outlineVariant = Color(0xFFEADFCB);

  // Estados semânticos (ThemeExtension)
  static const Color success = Color(0xFF376B50);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFE8EFE4);
  static const Color onSuccessContainer = Color(0xFF1F3B2C);
  static const Color progressTrack = Color(0xFFEBD9B7);

  // Utilitários
  static const Color inverseSurface = Color(0xFF351719);
  static const Color onInverseSurface = Color(0xFFFFFCF6);
  static const Color inversePrimary = Color(0xFFF0B9B4);
}

/// `ColorScheme` explícito (sem `fromSeed`, que distorce a paleta do Figma).
const ColorScheme appColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppPalette.primary,
  onPrimary: AppPalette.onPrimary,
  primaryContainer: AppPalette.primaryContainer,
  onPrimaryContainer: AppPalette.onPrimaryContainer,
  secondary: AppPalette.secondary,
  onSecondary: AppPalette.onSecondary,
  secondaryContainer: AppPalette.secondaryContainer,
  onSecondaryContainer: AppPalette.onSecondaryContainer,
  tertiary: AppPalette.tertiary,
  onTertiary: AppPalette.onTertiary,
  tertiaryContainer: AppPalette.tertiaryContainer,
  onTertiaryContainer: AppPalette.onTertiaryContainer,
  error: AppPalette.error,
  onError: AppPalette.onError,
  errorContainer: AppPalette.errorContainer,
  onErrorContainer: AppPalette.onErrorContainer,
  surface: AppPalette.surface,
  onSurface: AppPalette.onSurface,
  onSurfaceVariant: AppPalette.onSurfaceVariant,
  surfaceContainerLowest: AppPalette.surfaceContainerLowest,
  surfaceContainerLow: AppPalette.surfaceContainerLow,
  surfaceContainer: AppPalette.surfaceContainer,
  surfaceContainerHigh: AppPalette.surfaceContainerHigh,
  surfaceContainerHighest: AppPalette.surfaceContainerHighest,
  outline: AppPalette.outline,
  outlineVariant: AppPalette.outlineVariant,
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: AppPalette.inverseSurface,
  onInverseSurface: AppPalette.onInverseSurface,
  inversePrimary: AppPalette.inversePrimary,
  surfaceTint: AppPalette.primary,
);
