// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../core/database/database_init_cubit.dart';
// import '../../core/database/database_init_state.dart';
// import '../../core/services/user_preferences_service.dart';
// import '../../di/service_locator.dart';
// import '../commons/app_colors.dart';
//
// /// Dialog hỏi user có muốn tải database không
// class DatabaseDownloadDialog extends StatelessWidget {
//   const DatabaseDownloadDialog({super.key});
//
//   static Future<bool?> show(BuildContext context) {
//     return showDialog<bool>(
//       context: context,
//       barrierDismissible: false, // Không cho dismiss bằng tap outside
//       builder: (context) => const DatabaseDownloadDialog(),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       title: const Row(
//         children: [
//           Icon(Icons.download_rounded, color: AppColors.primary, size: 28),
//           SizedBox(width: 12),
//           Text(
//             'Download Dictionary',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: AppColors.primary,
//             ),
//           ),
//         ],
//       ),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'The app needs to download the dictionary to display word details, examples and grammar.',
//             style: TextStyle(
//               fontSize: 15,
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 16),
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.info_outline, color: AppColors.primary, size: 20),
//                 SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     'You can download it later in settings',
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(false);
//           },
//           child: const Text(
//             'Later',
//             style: TextStyle(
//               color: Colors.grey,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         ElevatedButton(
//           onPressed: () {
//             Navigator.of(context).pop(true);
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//           ),
//           child: const Text(
//             'Download Now',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// /// Dialog hiển thị progress khi đang tải database
// class DatabaseProgressDialog extends StatelessWidget {
//   const DatabaseProgressDialog({super.key});
//
//   static Future<void> show(
//     BuildContext context,
//     DatabaseInitCubit cubit,
//   ) async {
//     return showDialog(
//       context: context,
//       barrierDismissible: true, // Cho phép tap outside to dismiss
//       builder: (context) => BlocProvider.value(
//         value: cubit,
//         child: const DatabaseProgressDialog(),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<DatabaseInitCubit, DatabaseInitState>(
//       listener: (context, state) {
//         if (state.isCompleted) {
//           // Đánh dấu đã tải database thành công
//           getIt<UserPreferencesService>().setDatabaseDownloaded(true);
//           Navigator.of(context).pop();
//
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('✅ Dictionary downloaded successfully!'),
//               backgroundColor: AppColors.primary,
//               duration: Duration(seconds: 2),
//             ),
//           );
//         } else if (state.error != null) {
//           Navigator.of(context).pop();
//
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('❌ Error: ${state.error}'),
//               backgroundColor: Colors.red,
//               duration: const Duration(seconds: 3),
//             ),
//           );
//         }
//       },
//       builder: (context, state) {
//         final progress = state.progress;
//         final percentage = (progress * 100).toStringAsFixed(0);
//
//         return PopScope(
//           canPop: true, // Cho phép back button
//           child: AlertDialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Icon(
//                   Icons.cloud_download_rounded,
//                   size: 64,
//                   color: AppColors.primary,
//                 ),
//                 const SizedBox(height: 24),
//                 const Text(
//                   'Downloading Dictionary...',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 LinearProgressIndicator(
//                   value: progress,
//                   backgroundColor: Colors.grey.shade200,
//                   valueColor: const AlwaysStoppedAnimation<Color>(
//                     AppColors.primary,
//                   ),
//                   minHeight: 8,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   '$percentage%',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.primary,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   'You can exit and come back later',
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.grey.shade600,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
