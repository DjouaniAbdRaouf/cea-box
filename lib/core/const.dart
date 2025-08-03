// 📁 core/theme/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2A4496);
  static const Color secondary = Color(0xFF00BFA6);
  static const Color background = Color(0xFFF5F5F5);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFFA000);
  static const Color info = Color(0xFF29B6F6);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color gray = Colors.grey;
  static const Color lightGray = Color(0xFFEEEEEE);
  static const Color darkGray = Color(0xFF424242);
}

// 📁 core/constants/app_spacing.dart
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  static const double defaultPadding = md;
  static const double defaultMargin = md;
}

// 📁 core/constants/app_sizing.dart
class AppSize {
  static const double buttonHeight = 40.0;
  static const double inputHeight = 56.0;
  static const double appBarHeight = 64.0;
  static const double avatarRadius = 30.0;
  static const double iconSize = 24.0;
  static const double radiusDefault = 12.0;
  static const double radiusLarge = 14.0;
}

// 📁 core/constants/app_images.dart
class AppImages {
  static const String logo = 'assets/images/horizontal-logo.png';
  static const String circleLogo = 'assets/images/circle-logo.png';
  static const String circlePersonOne = 'images/person-image-circle.png';
  static const String circlePersonTwo = 'images/circle-person-two.png';
  static const String circlePersonThree = 'images/circle-person-three.png';
  // partners logos
  static const String partnerOne = 'images/partner0ne.png';
  static const String partnerTwo = 'images/partnerTwo.png';
  // other component
  static const String banner = 'images/banner.png';
  static const String avatar = 'images/check.png';
}

// 📁 core/constants/app_icons.dart
class AppIcons {
  static const String home = 'assets/icons/home.svg';
  static const String profile = 'assets/icons/profile.svg';
  static const String settings = 'assets/icons/settings.svg';
  static const String notification = 'assets/icons/notification.svg';
  static const String logout = 'assets/icons/logout.svg';
}

/// Clean route name constants
class AppRouteNames {
  static const String home = 'home';
  static const String about = 'about';
}
