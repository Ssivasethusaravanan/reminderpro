import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Modern Indigo Theme
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);

  // Secondary Colors
  static const Color secondary = Color(0xFFF59E0B);
  static const Color secondaryLight = Color(0xFFFBBF24);

  // Background Colors - Dark Mode Optimized
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);

  // Text Colors
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textTertiary = Color(0xFF64748B);

  // Semantic Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Reminder Type Colors
  static const Color paymentReminder = Color(0xFFEC4899);
  static const Color rechargeReminder = Color(0xFF8B5CF6);
  static const Color meetingReminder = Color(0xFF06B6D4);
  static const Color customReminder = Color(0xFF10B981);
  static const Color moneyOwedReminder = Color(0xFFF59E0B);
  static const Color moneyLentReminder = Color(0xFF6366F1);

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> successGradient = [
    Color(0xFF10B981),
    Color(0xFF059669),
  ];

  static const List<Color> warningGradient = [
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
  ];

  // Glass Morphism
  static const Color glassMorphism = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
}
// import 'package:flutter/material.dart';
//
// class AppColors {
//   // Primary Colors – Cosmic Blue
//   static const Color primary = Color(0xFF4F8BFF); // Vibrant Electric Blue
//   static const Color primaryLight = Color(0xFF7FB2FF); // Soft Sky Blue
//   static const Color primaryDark = Color(0xFF1E4AFF); // Deep Royal Neon Blue
//
//   // Secondary Colors – Aurora Purple/Teal
//   static const Color secondary = Color(0xFFB388FF); // Soft Purple Glow
//   static const Color secondaryLight = Color(0xFFCBA7FF); // Lavender Mist
//
//   // Background Colors – Ultra-Dark Modern
//   static const Color background = Color(0xFF0A0F1F); // Deep Space Blue-Black
//   static const Color surface = Color(0xFF111729); // Card Surface
//   static const Color surfaceLight = Color(0xFF1C2436); // Subtle Elevated Card
//
//   // Text Colors – High Contrast Neon White
//   static const Color textPrimary = Color(0xFFEAF1FF); // Soft Ice White
//   static const Color textSecondary = Color(0xFF9AA7C2); // Cool Gray
//   static const Color textTertiary = Color(0xFF6E7A94); // Dim Gray
//
//   // Semantic Colors – Modern Refined
//   static const Color success = Color(0xFF1DD1A1); // Mint Neon Green
//   static const Color warning = Color(0xFFFFB02E); // Amber Glow
//   static const Color error = Color(0xFFFF4C61); // Modern Coral Red
//   static const Color info = Color(0xFF3FA8FF); // Info Blue
//
//   // Reminder Type Colors – Harmonized Neon Palette
//   static const Color paymentReminder = Color(0xFFFF5FA2); // Neon Pink
//   static const Color rechargeReminder = Color(0xFF9D6CFF); // Purple Glow
//   static const Color meetingReminder = Color(0xFF00D4FF); // Aqua Cyan
//   static const Color customReminder = Color(0xFF28E6A6); // Aqua-Mint
//   static const Color moneyOwedReminder = Color(0xFFFFB02E); // Amber
//   static const Color moneyLentReminder = Color(0xFF4F8BFF); // Primary Blue
//
//   // Gradient Colors – Cosmic Glow
//   static const List<Color> primaryGradient = [
//     Color(0xFF4F8BFF),
//     Color(0xFF9D6CFF),
//   ];
//
//   static const List<Color> successGradient = [
//     Color(0xFF28E6A6),
//     Color(0xFF0EBE84),
//   ];
//
//   static const List<Color> warningGradient = [
//     Color(0xFFFFB02E),
//     Color(0xFFFF4C61),
//   ];
//
//   // Glass Morphism
//   static const Color glassMorphism = Color(0x14FFFFFF); // Softer than before
//   static const Color glassBorder = Color(0x26FFFFFF); // More visible edge
// }
// import 'package:flutter/material.dart';
//
// class AppColors {
//   // Primary Colors - Deep Dark Blue Spectrum
//   static const Color primary = Color(0xFF1E3A8A); // Rich dark blue
//   static const Color primaryLight = Color(0xFF3B82F6); // Soft sky blue
//   static const Color primaryDark = Color(0xFF172554); // Deep midnight blue
//
//   // Secondary Colors - Subtle Teal Accent
//   static const Color secondary = Color(0xFF2DD4BF); // Vibrant teal
//   static const Color secondaryLight = Color(0xFF6EE7B7); // Light seafoam
//
//   // Background Colors - Deep Dark with Rich Contrast
//   static const Color background = Color(0xFF0F172A); // Deep slate black
//   static const Color surface = Color(0xFF1E293B); // Dark gray-blue
//   static const Color surfaceLight = Color(0xFF334155); // Elevated dark gray
//
//   // Text Colors - Enhanced Readability on Dark
//   static const Color textPrimary = Color(0xFFE2E8F0); // Light silver
//   static const Color textSecondary = Color(0xFF94A3B8); // Muted steel gray
//   static const Color textTertiary = Color(0xFF64748B); // Soft slate
//
//   // Semantic Colors - Bold & Clear
//   static const Color success = Color(0xFF34D399); // Emerald green
//   static const Color warning = Color(0xFFF59E0B); // Warm amber
//   static const Color error = Color(0xFFEF4444); // Bright red
//   static const Color info = Color(0xFF60A5FA); // Light blue
//
//   // Reminder Type Colors - Distinct & Memorable
//   static const Color paymentReminder = Color(0xFFEC4899); // Deep pink
//   static const Color rechargeReminder = Color(0xFF8B5CF6); // Royal purple
//   static const Color meetingReminder = Color(0xFF67E8F9); // Light cyan
//   static const Color customReminder = Color(0xFF10B981); // Forest green
//   static const Color moneyOwedReminder = Color(0xFFEAB308); // Bright gold
//   static const Color moneyLentReminder = Color(0xFF6B21A8); // Deep violet
//
//   // Gradient Collections - Multiple Options
//   static const List<Color> primaryGradient = [
//     Color(0xFF1E3A8A),
//     Color(0xFF3B82F6),
//   ];
//
//   static const List<Color> successGradient = [
//     Color(0xFF34D399),
//     Color(0xFF10B981),
//   ];
//
//   static const List<Color> warningGradient = [
//     Color(0xFFF59E0B),
//     Color(0xFFEAB308),
//   ];
//
//   static const List<Color> heroGradient = [
//     Color(0xFF1E3A8A),
//     Color(0xFF67E8F9),
//   ];
//
//   static const List<Color> sunsetGradient = [
//     Color(0xFFEC4899),
//     Color(0xFF8B5CF6),
//     Color(0xFF6B21A8),
//   ];
//
//   // Glass Morphism - Enhanced
//   static const Color glassMorphism = Color(0x1FE2E8F0); // Light silver tint
//   static const Color glassBorder = Color(0x40E2E8F0); // Subtle border
//   static const Color glassHighlight = Color(0x0AE2E8F0); // Faint highlight
//
//   // Accent & Highlights
//   static const Color accentPink = Color(0xFFEC4899); // Deep pink
//   static const Color accentCyan = Color(0xFF67E8F9); // Light cyan
//   static const Color accentGold = Color(0xFFEAB308); // Bright gold
//
//   // Shadows & Overlays
//   static const Color shadowDark = Color(0x400F172A); // Deep slate black
//   static const Color shadowLight = Color(0x1A1E293B); // Dark gray-blue
//   static const Color overlay = Color(0x800F172A); // Semi-transparent dark
// }
// import 'package:flutter/material.dart';
//
// class AppColors {
//   // Primary Colors - Professional Blue-Gray Spectrum
//   static const Color primary = Color(0xFF2B4063); // Deep slate blue
//   static const Color primaryLight = Color(0xFF6B7280); // Light slate
//   static const Color primaryDark = Color(0xFF1E2A44); // Dark navy
//
//   // Secondary Colors - Subtle Green Accent
//   static const Color secondary = Color(0xFF4A704A); // Muted green
//   static const Color secondaryLight = Color(0xFF8BA68B); // Soft green-gray
//
//   // Background Colors - Clean and Neutral
//   static const Color background = Color(0xFFF5F7FA); // Light gray-white
//   static const Color surface = Color(0xFFFFFFFA); // Near-white
//   static const Color surfaceLight = Color(0xFFF0F2F5); // Subtle highlight
//
//   // Text Colors - High Readability
//   static const Color textPrimary = Color(0xFF1E2A44); // Dark navy
//   static const Color textSecondary = Color(0xFF4B5563); // Medium gray
//   static const Color textTertiary = Color(0xFF6B7280); // Light gray
//
//   // Semantic Colors - Clear and Professional
//   static const Color success = Color(0xFF3B7A57); // Deep teal
//   static const Color warning = Color(0xFF9A5F2A); // Warm brown
//   static const Color error = Color(0xFF8B2E2E); // Muted red
//   static const Color info = Color(0xFF3B5B9A); // Soft blue
//
//   // Reminder Type Colors - Distinct Yet Subdued
//   static const Color paymentReminder = Color(0xFF6B4E89); // Plum
//   static const Color rechargeReminder = Color(0xFF5A6F8A); // Steel blue
//   static const Color meetingReminder = Color(0xFF4A704A); // Muted green
//   static const Color customReminder = Color(0xFF3B7A57); // Deep teal
//   static const Color moneyOwedReminder = Color(0xFF9A5F2A); // Warm brown
//   static const Color moneyLentReminder = Color(0xFF2B4063); // Deep slate blue
//
//   // Gradient Collections - Multiple Options
//   static const List<Color> primaryGradient = [
//     Color(0xFF2B4063),
//     Color(0xFF6B7280),
//   ];
//
//   static const List<Color> successGradient = [
//     Color(0xFF3B7A57),
//     Color(0xFF4A704A),
//   ];
//
//   static const List<Color> warningGradient = [
//     Color(0xFF9A5F2A),
//     Color(0xFF6B4E89),
//   ];
//
//   static const List<Color> heroGradient = [
//     Color(0xFF2B4063),
//     Color(0xFF3B5B9A),
//   ];
//
//   static const List<Color> sunsetGradient = [
//     Color(0xFF6B4E89),
//     Color(0xFF5A6F8A),
//     Color(0xFF3B7A57),
//   ];
//
//   // Glass Morphism - Enhanced
//   static const Color glassMorphism = Color(0x1F1E2A44); // Dark navy tint
//   static const Color glassBorder = Color(0x401E2A44); // Subtle border
//   static const Color glassHighlight = Color(0x0A1E2A44); // Faint highlight
//
//   // Accent & Highlights
//   static const Color accentPink = Color(0xFF6B4E89); // Plum
//   static const Color accentCyan = Color(0xFF3B5B9A); // Soft blue
//   static const Color accentGold = Color(0xFF9A5F2A); // Warm brown
//
//   // Shadows & Overlays
//   static const Color shadowDark = Color(0x1A1E2A44); // Soft navy
//   static const Color shadowLight = Color(0x0A6B7280); // Very light gray
//   static const Color overlay = Color(0x1F1E2A44); // Subtle dark overlay
// }
// import 'package:flutter/material.dart';
//
// class AppColors {
//   // Primary Colors - Elegant Corporate Blue
//   static const Color primary = Color(0xFF1E3A8A); // Rich corporate blue
//   static const Color primaryLight = Color(0xFF93C5FD); // Soft sky blue
//   static const Color primaryDark = Color(0xFF172554); // Deep navy
//
//   // Secondary Colors - Subtle Charcoal Accent
//   static const Color secondary = Color(0xFF4B5E6A); // Muted charcoal
//   static const Color secondaryLight = Color(0xFF9CA3AF); // Light gray
//
//   // Background Colors - Crisp and Professional
//   static const Color background = Color(0xFFF9FAFB); // Clean off-white
//   static const Color surface = Color(0xFFFFFFFA); // Pure white tint
//   static const Color surfaceLight = Color(0xFFF3F4F6); // Subtle gray-white
//
//   // Text Colors - Sharp Readability
//   static const Color textPrimary = Color(0xFF1E3A8A); // Rich blue
//   static const Color textSecondary = Color(0xFF4B5E6A); // Muted charcoal
//   static const Color textTertiary = Color(0xFF6B7280); // Soft gray
//
//   // Semantic Colors - Precise and Dignified
//   static const Color success = Color(0xFF166534); // Deep forest green
//   static const Color warning = Color(0xFF92400E); // Warm bronze
//   static const Color error = Color(0xFF7F1D1D); // Muted maroon
//   static const Color info = Color(0xFF1E40AF); // Bold cobalt
//
//   // Reminder Type Colors - Subdued and Distinct
//   static const Color paymentReminder = Color(0xFF5B21B6); // Deep violet
//   static const Color rechargeReminder = Color(0xFF164E63); // Dark teal
//   static const Color meetingReminder = Color(0xFF1E3A8A); // Rich blue
//   static const Color customReminder = Color(0xFF166534); // Deep green
//   static const Color moneyOwedReminder = Color(0xFF92400E); // Warm bronze
//   static const Color moneyLentReminder = Color(0xFF1E40AF); // Bold cobalt
//
//   // Gradient Collections - Sophisticated Transitions
//   static const List<Color> primaryGradient = [
//     Color(0xFF1E3A8A),
//     Color(0xFF93C5FD),
//   ];
//
//   static const List<Color> successGradient = [
//     Color(0xFF166534),
//     Color(0xFF22C55E),
//   ];
//
//   static const List<Color> warningGradient = [
//     Color(0xFF92400E),
//     Color(0xFFF59E0B),
//   ];
//
//   static const List<Color> heroGradient = [
//     Color(0xFF1E3A8A),
//     Color(0xFF1E40AF),
//   ];
//
//   static const List<Color> sunsetGradient = [
//     Color(0xFF5B21B6),
//     Color(0xFF6B7280),
//     Color(0xFF164E63),
//   ];
//
//   // Glass Morphism - Enhanced
//   static const Color glassMorphism = Color(0x1F1E3A8A); // Rich blue tint
//   static const Color glassBorder = Color(0x401E3A8A); // Subtle border
//   static const Color glassHighlight = Color(0x0A1E3A8A); // Faint highlight
//
//   // Accent & Highlights
//   static const Color accentPink = Color(0xFF5B21B6); // Deep violet
//   static const Color accentCyan = Color(0xFF164E63); // Dark teal
//   static const Color accentGold = Color(0xFF92400E); // Warm bronze
//
//   // Shadows & Overlays
//   static const Color shadowDark = Color(0x1A1E2A44); // Soft navy
//   static const Color shadowLight = Color(0x0A6B7280); // Very light gray
//   static const Color overlay = Color(0x1F1E3A8A); // Subtle blue overlay
// }
