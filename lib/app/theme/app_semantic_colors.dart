import 'package:material_ui/material_ui.dart';

import 'app_color_scheme.dart';

/// Cores com significado de domínio que o Material 3 não cobre.
///
/// Acessar sempre via `Theme.of(context).extension<AppSemanticColors>()!`.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.progressTrack,
    required this.bodyText,
  });

  /// Status "Ativo" / variação positiva.
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;

  /// Trilho da barra de progresso de saldo.
  final Color progressTrack;

  /// Cor de corpo de texto (distinta de `onSurface`, que é de títulos).
  final Color bodyText;

  static const AppSemanticColors light = AppSemanticColors(
    success: AppPalette.success,
    onSuccess: AppPalette.onSuccess,
    successContainer: AppPalette.successContainer,
    onSuccessContainer: AppPalette.onSuccessContainer,
    progressTrack: AppPalette.progressTrack,
    bodyText: AppPalette.bodyText,
  );

  @override
  AppSemanticColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? progressTrack,
    Color? bodyText,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      progressTrack: progressTrack ?? this.progressTrack,
      bodyText: bodyText ?? this.bodyText,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      bodyText: Color.lerp(bodyText, other.bodyText, t)!,
    );
  }
}
