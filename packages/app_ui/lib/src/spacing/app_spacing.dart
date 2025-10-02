/// {@template app_spacing}
/// Spacing scale for the app.
/// {@endtemplate}
abstract class AppSpacing {
  /// The default spacing unit.
  static const double spaceUnit = 16;

  /// xxxs spacing value (1 pt)
  static const double xxxs = spaceUnit / 16;

  /// xxs spacing value (2 pt)
  static const double xxs = spaceUnit / 8;

  /// xs spacing value (4 pt)
  static const double xs = spaceUnit / 4;

  /// sm spacing value (8 pt)
  static const double sm = spaceUnit / 2;

  /// md spacing value (12 pt)
  static const double md = spaceUnit * 0.75;

  /// lg spacing value (16 pt)
  static const double lg = spaceUnit;

  /// xl spacing value (24 pt)
  static const double xl = spaceUnit * 1.5;

  /// xxl spacing value (40 pt)
  static const double xxl = spaceUnit * 2.5;

  /// xxxl spacing value (64 pt)
  static const double xxxl = spaceUnit * 4;
}
