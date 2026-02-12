import 'package:flutter/material.dart';

class AppColors {
  // Main background color
  static const Color background = Color(0xFF0F172B); // Updated background color
  static const Color darkNavy = Color(0xFF0F172B); // New explicit dark navy color

  // Color for cards and surfaces slightly lighter than the background
  static const Color card = Color(0xFF1C1E3D); // Keep original card color
  static const Color darkBlue = Color(0xFF1A202C); // New card color used in CommunityScreen

  // Text colors
  static const Color text = Colors.white;
  static const Color textSlightlyFaded = Color(0xFFBDBDBD); // A light grey
  static const Color textFaded = Color(0xFF8D8D8D);

  // Gradient colors for buttons and highlights
  static const Color gradientPurple = Color(0xFF903AFF);
  static const Color gradientBlue = Color(0xFF3A8DFF);

  // Accent colors from the UI
  static const Color orange = Color(0xFFFF9F43);
  static const Color green = Color(0xFF20C997);
  static const Color purple = Color(0xFF6F42C1); // Original purple
  static const Color pink = Color(0xFFEC4899); // Adjusted pink for header gradient
  static const Color primaryPurple = Color(0xFF8B5CF6); // New purple from CommunityScreen
  static const Color cyan = Color(0xFF06B6D4); // New cyan from CommunityScreen


  // Bottom navigation bar colors
  static const Color navBarBackground = Color(0xFF0F172B); // Updated nav bar background
  static const Color navBarSelected = Color(0xFF3A8DFF);
  static const Color navBarUnselected = Color(0xFF7A7A9E);

  // --- Specific colors for Home Screen header and timeline ---
  static const Color headerGradientLeft = Color(0xFF009966);
  static const Color headerGradientRight = Color(0xFF0093B7);

  static const Color timelineCompletedColor = Color(0xFF00B77A);
  static const Color timelineInProgressCircleColor = Color(0xFF00A9E1);
  static const Color timelineLockedLineStartColor = Color(0xFF314158);
  static const Color timelineLockedLineEndColor = Color(0xFF0093B7);
  // --- End of specific colors ---

  // --- New colors for Stat Cards and Profile Circle ---
  static const Color rachaSquareColor = Color(0xFFFF6900);
  static const Color pointsSquareColor = Color(0xFFF0B100);
  static const Color profileCircleBg = Color(0xFFFE9A00);
  static const Color profileCircleBorder = Color(0xFFFFB700);

  // --- New colors for Profile Screen ---
  static const Color badgeRedOrange = Color(0xFFF97316);
  static const Color badgePinkPurple = Color(0xFFBE185D);
  static const Color badgeYellowOrange = Color(0xFFF59E0B);

  // --- New colors for Score Screen header ---
  static const Color headerScoreGradientLeft = Color(0xFF8B5CF6);
  static const Color headerScoreGradientRight = Color(0xFF06B6D4);
  static const Color red = Color(0xFFEF4444); // New red color

  // --- New colors for Score Screen "Sigue Asi" card ---
  static const Color sigueAsiGradientStart = Color(0xFF4C1D95);
  static const Color sigueAsiGradientEnd = Color(0xFF8B5CF6);

  // --- New colors for Podium in Score Screen ---
  static const Color podium1GradientStart = Color(0xFFFDC200);
  static const Color podium1GradientEnd = Color(0xFFE37700);
  static const Color podium1Border = Color(0xFFFFDA7D);
  
  static const Color podium2GradientStart = Color(0xFF9D9D9D);
  static const Color podium2GradientEnd = Color(0xFF45556C);
  static const Color podium2Border = Color(0xFFFFFFFF);

  static const Color podium3GradientStart = Color(0xFFD56801);
  static const Color podium3GradientEnd = Color(0xFFBF5100);
  static const Color podium3Border = Color(0xFFFFB700);
}
