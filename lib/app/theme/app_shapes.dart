import 'package:material_ui/material_ui.dart';

import 'app_color_scheme.dart';
import 'app_spacing.dart';

/// Formas compartilhadas: elevação 0, profundidade por borda.
abstract final class AppShapes {
  static const RoundedRectangleBorder card = RoundedRectangleBorder(
    borderRadius: AppRadius.containerBorder,
    side: BorderSide(color: AppPalette.outline),
  );

  static const RoundedRectangleBorder control = RoundedRectangleBorder(
    borderRadius: AppRadius.controlBorder,
  );

  static const StadiumBorder pill = StadiumBorder();

  static OutlineInputBorder inputBorder({
    Color color = AppPalette.outline,
    double width = 1,
  }) {
    return OutlineInputBorder(
      borderRadius: AppRadius.containerBorder,
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
