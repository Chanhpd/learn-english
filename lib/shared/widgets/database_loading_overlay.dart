// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:learn_chinese/shared/commons/app_colors.dart';
// import '../../core/database/database_init_cubit.dart';
// import '../../core/database/database_init_state.dart';
//
// class DatabaseLoadingOverlay extends StatelessWidget {
//   const DatabaseLoadingOverlay({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DatabaseInitCubit, DatabaseInitState>(
//       builder: (context, state) {
//         if (state.isCompleted || state.error != null) {
//           return const SizedBox.shrink();
//         }
//         if (state.isInitializing) {
//           return ProgressOverlay(state: state);
//         }
//
//         return const SizedBox.shrink();
//       },
//     );
//   }
// }
//
// class ProgressOverlay extends StatelessWidget {
//   final DatabaseInitState state;
//
//   const ProgressOverlay({super.key, required this.state});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(top: 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.primary,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withValues(alpha: 0.3),
//             blurRadius: 15,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withValues(alpha: 0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.cloud_download_rounded,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//                 const SizedBox(width: 14),
//                 // Text Title & Subtitle
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Initializing Data',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         'Preparing for first use...',
//                         style: TextStyle(
//                           color: Colors.white.withValues(alpha: 0.8),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     '${(state.progress * 100).toInt()}%',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       fontFeatures: [FontFeature.tabularFigures()],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//
//             TweenAnimationBuilder<double>(
//               tween: Tween<double>(begin: 0, end: state.progress),
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeOutCubic,
//               builder: (context, value, _) {
//                 return Column(
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(10),
//                       child: LinearProgressIndicator(
//                         value: value,
//                         backgroundColor: Colors.black.withValues(alpha: 0.2),
//                         valueColor: const AlwaysStoppedAnimation<Color>(
//                           Colors.white,
//                         ),
//                         minHeight: 8,
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//           ],
//         ),
//       );
//   }
// }
