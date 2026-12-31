import 'package:flutter/widgets.dart';

enum DeviceScreenType { mobile, tablet, desktop }

abstract final class Responsive {
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1024;

  static DeviceScreenType of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= tabletMaxWidth) return DeviceScreenType.desktop;
    if (width >= mobileMaxWidth) return DeviceScreenType.tablet;
    return DeviceScreenType.mobile;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == DeviceScreenType.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == DeviceScreenType.tablet;

  static bool isDesktop(BuildContext context) =>
      of(context) == DeviceScreenType.desktop;

  static int gridColumns(BuildContext context) {
    return switch (of(context)) {
      DeviceScreenType.mobile => 1,
      DeviceScreenType.tablet => 2,
      DeviceScreenType.desktop => 3,
    };
  }
}

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    return switch (Responsive.of(context)) {
      DeviceScreenType.desktop => desktop ?? tablet ?? mobile,
      DeviceScreenType.tablet => tablet ?? mobile,
      DeviceScreenType.mobile => mobile,
    };
  }
}
