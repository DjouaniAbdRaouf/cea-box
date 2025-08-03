import 'package:ceabox/core/const.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  // Global color scheme from AppColors
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.secondary,
    onSecondary: AppColors.white,
    error: AppColors.error,
    onError: AppColors.white,
    background: AppColors.background,
    onBackground: AppColors.textPrimary,
    surface: AppColors.white,
    onSurface: AppColors.textSecondary,
  ),

  // Text theme using GoogleFonts.inter
  textTheme: GoogleFonts.interTextTheme().copyWith(
    bodyMedium: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
    titleLarge: GoogleFonts.inter(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold),
    labelLarge: GoogleFonts.inter(color: AppColors.secondary, fontWeight: FontWeight.w600),
  ),

  // AppBar configuration
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.white,
    elevation: 0,
    titleTextStyle: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w600),
    iconTheme: const IconThemeData(color: AppColors.textPrimary),
  ),

  // Card appearance
  cardTheme: CardThemeData(
    color: AppColors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
  ),

  // Elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      minimumSize: const Size(120, 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  ),

  // Input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.lightGray,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    hintStyle: GoogleFonts.inter(color: AppColors.textSecondary),
    labelStyle: GoogleFonts.inter(color: AppColors.textPrimary),
  ),

  // Scaffold background color
  scaffoldBackgroundColor: AppColors.background,
);
