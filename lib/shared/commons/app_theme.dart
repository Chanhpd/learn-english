// import 'package:flutter/material.dart';
// import 'app_colors.dart';
// import 'app_text_style.dart';
//
// class AppTheme {
//   static ThemeData get lightTheme {
//     return ThemeData(
//       primaryColor: AppColors.primary_700,
//       colorScheme: const ColorScheme.light(
//         primary: AppColors.primary_700,
//         secondary: AppColors.secondary_500,
//         surface: AppColors.neutral_0,
//         // background: AppColors.background,
//         error: AppColors.danger_500,
//         onPrimary: Colors.white,
//         onSecondary: Colors.white,
//         onSurface: AppColors.neutral_500,
//         // onBackground: AppColors.neutral_500,
//         onError: Colors.white,
//         brightness: Brightness.light,
//       ),
//       scaffoldBackgroundColor: AppColors.background,
//       appBarTheme: AppBarTheme(
//         backgroundColor: Colors.white,
//         foregroundColor: AppColors.neutral_500,
//         elevation: 0,
//         titleTextStyle: AppTextStyle.nunito18W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         iconTheme: const IconThemeData(color: AppColors.neutral_500),
//       ),
//       textTheme: TextTheme(
//         displayLarge: AppTextStyle.nunito32W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         displayMedium: AppTextStyle.nunito28W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         displaySmall: AppTextStyle.nunito24W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         headlineMedium: AppTextStyle.nunito20W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         headlineSmall: AppTextStyle.nunito18W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         titleLarge: AppTextStyle.nunito16W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         titleMedium: AppTextStyle.nunito14W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         titleSmall: AppTextStyle.nunito12W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         bodyLarge: AppTextStyle.nunito16W400.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         bodyMedium: AppTextStyle.nunito14W400.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         bodySmall: AppTextStyle.nunito12W400.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         labelLarge: AppTextStyle.nunito14W600.copyWith(
//           color: AppColors.neutral_500,
//         ),
//         labelSmall: AppTextStyle.nunito10W700.copyWith(
//           color: AppColors.neutral_500,
//         ),
//       ),
//       buttonTheme: ButtonThemeData(
//         buttonColor: AppColors.primary_700,
//         textTheme: ButtonTextTheme.primary,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primary_700,
//           foregroundColor: Colors.white,
//           textStyle: AppTextStyle.nunito14W600,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: AppColors.neutral_100,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: AppColors.primary_700),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: AppColors.danger_500),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: AppColors.danger_500),
//         ),
//         labelStyle: AppTextStyle.nunito14W400.copyWith(
//           color: AppColors.neutral_400,
//         ),
//         hintStyle: AppTextStyle.nunito14W400.copyWith(
//           color: AppColors.neutral_300,
//         ),
//         errorStyle: AppTextStyle.nunito12W400.copyWith(
//           color: AppColors.danger_500,
//         ),
//       ),
//       fontFamily: 'Nunito',
//     );
//   }
//
//   static ThemeData get darkTheme {
//     return ThemeData(
//       primaryColor: AppColors.primary_700,
//       colorScheme: const ColorScheme.dark(
//         primary: AppColors.primary_700,
//         secondary: AppColors.secondary_500,
//         surface: Color(0xFF1F1F1F),
//         // background: Color(0xFF121212),
//         error: AppColors.danger_500,
//         onPrimary: Colors.white,
//         onSecondary: Colors.white,
//         onSurface: Colors.white,
//         // onBackground: Colors.white,
//         onError: Colors.white,
//         brightness: Brightness.dark,
//       ),
//       scaffoldBackgroundColor: const Color(0xFF121212),
//       appBarTheme: AppBarTheme(
//         backgroundColor: const Color(0xFF1F1F1F),
//         foregroundColor: Colors.white,
//         elevation: 0,
//         titleTextStyle: AppTextStyle.nunito18W700.copyWith(color: Colors.white),
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       textTheme: TextTheme(
//         displayLarge: AppTextStyle.nunito32W700.copyWith(color: Colors.white),
//         displayMedium: AppTextStyle.nunito28W700.copyWith(color: Colors.white),
//         displaySmall: AppTextStyle.nunito24W700.copyWith(color: Colors.white),
//         headlineMedium: AppTextStyle.nunito20W700.copyWith(color: Colors.white),
//         headlineSmall: AppTextStyle.nunito18W700.copyWith(color: Colors.white),
//         titleLarge: AppTextStyle.nunito16W700.copyWith(color: Colors.white),
//         titleMedium: AppTextStyle.nunito14W700.copyWith(color: Colors.white),
//         titleSmall: AppTextStyle.nunito12W700.copyWith(color: Colors.white),
//         bodyLarge: AppTextStyle.nunito16W400.copyWith(color: Colors.white70),
//         bodyMedium: AppTextStyle.nunito14W400.copyWith(color: Colors.white70),
//         bodySmall: AppTextStyle.nunito12W400.copyWith(color: Colors.white70),
//         labelLarge: AppTextStyle.nunito14W600.copyWith(color: Colors.white),
//         labelSmall: AppTextStyle.nunito10W700.copyWith(color: Colors.white70),
//       ),
//       buttonTheme: ButtonThemeData(
//         buttonColor: AppColors.primary_700,
//         textTheme: ButtonTextTheme.primary,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primary_700,
//           foregroundColor: Colors.white,
//           textStyle: AppTextStyle.nunito14W600,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: const Color(0xFF2A2A2A),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: AppColors.primary_700),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: AppColors.danger_500),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: AppColors.danger_500),
//         ),
//         labelStyle: AppTextStyle.nunito14W400.copyWith(color: Colors.white70),
//         hintStyle: AppTextStyle.nunito14W400.copyWith(color: Colors.white38),
//         errorStyle: AppTextStyle.nunito12W400.copyWith(
//           color: AppColors.danger_500,
//         ),
//       ),
//       fontFamily: 'Nunito',
//     );
//   }
// }
