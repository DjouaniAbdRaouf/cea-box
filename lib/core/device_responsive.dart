// 📁 core/helpers/responsive_breakpoints.dart

import 'package:flutter/material.dart';

enum DeviceScreenType { mobile, tablet, desktop, large }

class ResponsiveLayout {
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1024;
  static const double desktopMaxWidth = 1440;

  /// Detect the current device type based on screen width
  static DeviceScreenType getDeviceType(MediaQueryData mediaQuery) {
    final double width = mediaQuery.size.width;

    if (width <= mobileMaxWidth) return DeviceScreenType.mobile;
    if (width <= tabletMaxWidth) return DeviceScreenType.tablet;
    if (width <= desktopMaxWidth) return DeviceScreenType.desktop;
    return DeviceScreenType.large;
  }

  /// Check device type easily
  static bool isMobile(BuildContext context) => getDeviceType(MediaQuery.of(context)) == DeviceScreenType.mobile;
  static bool isTablet(BuildContext context) => getDeviceType(MediaQuery.of(context)) == DeviceScreenType.tablet;
  static bool isDesktop(BuildContext context) => getDeviceType(MediaQuery.of(context)) == DeviceScreenType.desktop;
  static bool isLargeScreen(BuildContext context) => getDeviceType(MediaQuery.of(context)) == DeviceScreenType.large;
}

extension ResponsiveContext on BuildContext {
  DeviceScreenType get screenType => ResponsiveLayout.getDeviceType(MediaQuery.of(this));

  bool get isMobile => screenType == DeviceScreenType.mobile;
  bool get isTablet => screenType == DeviceScreenType.tablet;
  bool get isDesktop => screenType == DeviceScreenType.desktop;
  bool get isLargeScreen => screenType == DeviceScreenType.large;

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
}
