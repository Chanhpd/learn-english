import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Xanh ngọc nhẹ nhàng, dịu mắt
  static const Color primary = Color(0xff62bfba);  // Xanh ngọc chủ đạo
  static const Color primaryLight = Color(0xFFB0E0DC); // Xanh ngọc sáng
  static const Color primaryDark = Color(0xFF5FA9A3); // Xanh ngọc đậm

  // Secondary Colors - Xanh lá nhạt, hài hòa với xanh ngọc
  static const Color secondary = Color(0xFF95D5B2); // Xanh lá mint
  static const Color secondaryLight = Color(0xFFB8E6D5); // Xanh lá sáng
  static const Color secondaryDark = Color(0xFF74C69D); // Xanh lá đậm

  // Accent Colors - Cam đào nhẹ cho điểm nhấn, nút call-to-action
  static const Color accent = Color(0xFFFFB088); // Cam đào ấm
  static const Color accentLight = Color(0xFFFFCBA8); // Cam đào nhạt
  static const Color accentDark = Color(0xFFFF9A68); // Cam đào đậm

  // Background Colors - Trắng ngà và xanh nhạt để tạo không gian thoáng đãng
  static const Color background = Color(0xFFD4F1F4); // Nền trắng xanh nhẹ
  static const Color surface = Color(0xFFFFFFFF); // Mặt card trắng tinh
  static const Color surfaceVariant = Color(0xFFE8F5F4); // Biến thể nền xanh nhạt
  static const Color onSurface = Color(0xFF2D3E3F); // Text color on surface
  static const Color onSurfaceVariant = Color(0xFF5F7172); // Text color on surface variant

  // Text Colors - Xám xanh đậm để dễ đọc trên nền sáng
  static const Color textPrimary = Color(0xFF2D3E3F); // Xám xanh đậm
  static const Color textSecondary = Color(0xFF5F7172); // Xám xanh vừa
  static const Color textDisabled = Color(0xFFABBDBE); // Xám xanh nhạt
  static const Color textOnPrimary = Color(0xFFFFFFFF); // Trắng cho nút/nền màu

  // Status Colors - Rõ ràng, mềm mại
  static const Color success = Color(0xFF52C688); // Xanh lá tươi
  static const Color warning = Color(0xFFFFBD5A); // Vàng cam nhẹ
  static const Color error = Color(0xFFFF8787); // Đỏ hồng nhẹ
  static const Color info = Color(0xFF6BAED6); // Xanh dương pastel

  // Border Colors
  static const Color border = Color(0xFFD9ECEB); // Xanh ngọc rất nhạt
  static const Color borderFocus = Color(0xFF89CEC9); // Xanh ngọc chủ đạo
  static const Color outline = Color(0xFFD9ECEB); // Border outline

  // Neutral Colors (for compatibility)
  static const Color neutral_100 = Color(0xFFF5F5F5); // Very light gray
  static const Color neutral_200 = Color(0xFFE5E5E5); // Light gray
  static const Color neutral_300 = Color(0xFFD9ECEB); // Medium gray (same as border)
  static const Color neutral_400 = Color(0xFF5F7172); // Dark gray (same as textSecondary)
  static const Color neutral_500 = Color(0xFF2D3E3F); // Very dark gray (same as textPrimary)

  // Status Colors with shades (for compatibility)
  static const Color success_500 = Color(0xFF52C688); // Same as success
  static const Color warning_500 = Color(0xFFFFBD5A); // Same as warning
  static const Color danger_500 = Color(0xFFFF8787); // Same as error
  static const Color secondary_500 = Color(0xFF95D5B2); // Same as secondary
  static const Color textGray = Color(0xFF979ca8);
  // Shadow Colors
  static const Color shadow = Color(0x14000000); // Bóng nhẹ hơn
  static const Color shadowLight = Color(0x08000000); // Bóng rất nhẹ

  // Gradients - Xanh ngọc chuyển sang xanh lá mint
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF89CEC9), // Xanh ngọc
      Color(0xFF95D5B2), // Xanh lá mint
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [
      Color(0xFFB0E0DC), // Xanh ngọc sáng
      Color(0xFFB8E6D5), // Xanh lá sáng
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [
      Color(0xFFFFB088), // Cam đào
      Color(0xFFFFCBA8), // Cam đào nhạt
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const primary_100 = Color(0xFFE0F7F7);
  static const primary_700 = Color(0xFF339999);
  static const neutral500 = Color(0xFF2D3E3F);
  static const neutral600 = Color(0xFF1F2A2B);
  static const neutral700 = Color(0xFF162021);
  static const secondary_100 = Color(0xFFF0FAF8);
  static const danger_100 = Color(0xFFFFE5E5);
  static const textColor = Color(0xFF2D3E3F);
  static const background100 =  Color(0xFFF7FCFC);

}