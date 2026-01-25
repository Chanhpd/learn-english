// import 'package:flutter/material.dart';
// import '../../commons/app_colors.dart';
// import '../../../l10n/generated/app_localizations.dart';
// import '../../../domain/entities/notification.dart';
// import '../icon/svg_icon.dart';
//
// class NotificationCard extends StatelessWidget {
//   final NotificationEntity notification;
//
//   const NotificationCard({super.key, required this.notification});
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(24),
//           margin: const EdgeInsets.only(bottom: 16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(24),
//             border: Border.all(color: AppColors.neutral_200, width: 1),
//             boxShadow: const [
//               BoxShadow(
//                 color: AppColors.neutral_200,
//                 blurRadius: 4,
//                 offset: Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 width: 48,
//                 height: 48,
//                 decoration: const BoxDecoration(
//                   color: AppColors.secondary_100,
//                   borderRadius: BorderRadius.all(Radius.circular(13)),
//                 ),
//                 child: const Center(
//                   child: SvgIcon(
//                     assetPath: 'assets/icon/others/streak.svg',
//                     size: 32,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             notification.title,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w700,
//                               color: AppColors.neutral_500,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       notification.description,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         color: AppColors.neutral_400,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         if (notification.isNew)
//           Positioned(
//             top: -10,
//             right: 24,
//             child: Container(
//               height: 20,
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//               decoration: BoxDecoration(
//                 color: Colors.red,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(
//                 AppLocalizations.of(context)!.newMessage,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//       ],
//     );
//   }
// }
