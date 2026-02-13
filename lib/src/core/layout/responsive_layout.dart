import 'package:flutter/widgets.dart';

import 'breakpoints.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.mobile,
    required this.tablet,
    required this.desktop,
    super.key,
  });

  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  @override
  Widget build(BuildContext context) {
    return switch (context.deviceType) {
      DeviceType.mobile => mobile,
      DeviceType.tablet => tablet,
      DeviceType.desktop => desktop,
    };
  }
}

extension ResponsiveContext on BuildContext {
  DeviceType get deviceType {
    final shortestSide = MediaQuery.sizeOf(this).shortestSide;
    if (shortestSide <= AppBreakpoints.mobileMax) return DeviceType.mobile;
    if (shortestSide <= AppBreakpoints.tabletMax) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  T responsiveValue<T>({required T mobile, T? tablet, T? desktop}) {
    return switch (deviceType) {
      DeviceType.mobile => mobile,
      DeviceType.tablet => tablet ?? mobile,
      DeviceType.desktop => desktop ?? tablet ?? mobile,
    };
  }
}
