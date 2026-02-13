/// Adaptive breakpoints based on shortest side.
///
/// Using shortest side keeps orientation changes predictable and allows desktop
/// windows to resize naturally.
abstract final class AppBreakpoints {
  static const double mobileMax = 599;
  static const double tabletMax = 1023;
}

enum DeviceType { mobile, tablet, desktop }
