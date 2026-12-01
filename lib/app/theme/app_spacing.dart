import 'package:material_ui/material_ui.dart';

/// Espaçamento e raios do design (Figma `PI5 - Cantina Facil`).
abstract final class AppSpacing {
  /// Margem lateral das telas.
  static const double screen = 20;

  /// Distância entre seções.
  static const double section = 24;

  /// Padding interno de card.
  static const double card = 16;

  /// Distância entre elementos dentro de um bloco.
  static const double inline = 12;
  static const double inlineLarge = 14;

  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Alvo mínimo de toque (WCAG/ Material).
  static const double minTapTarget = 48;
}

/// Raios de canto.
abstract final class AppRadius {
  /// Botões, ícones e thumbs.
  static const double control = 10;

  /// Cards, inputs e topo do bottom nav.
  static const double container = 16;

  /// Chips e pills.
  static const double pill = 100;

  static const BorderRadius controlBorder = BorderRadius.all(
    Radius.circular(control),
  );
  static const BorderRadius containerBorder = BorderRadius.all(
    Radius.circular(container),
  );
  static const BorderRadius pillBorder = BorderRadius.all(
    Radius.circular(pill),
  );
}
