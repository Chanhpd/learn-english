// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import '../../commons/app_colors.dart';
// import '../../commons/app_icons.dart';
// import '../../commons/app_text_style.dart';
// import '../../../l10n/generated/app_localizations.dart';
// import '../icon/svg_icon.dart';
//
// class TopicTile extends StatelessWidget {
//   final bool isCompleted;
//   final bool isVisibleLine;
//   const TopicTile({
//     super.key,
//     this.isVisibleLine = true,
//     this.isCompleted = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         context.push('/home/vocabulary/select-game');
//       },
//       child: Row(
//         children: [
//           Stack(
//             clipBehavior: Clip.none,
//             alignment: Alignment.topCenter,
//             children: [
//               SvgIcon(
//                 assetPath:
//                     isCompleted ? AppIcons.othersStar : AppIcons.othersGrayStar,
//                 size: 32,
//               ),
//               isVisibleLine
//                   ? Positioned(
//                     top: 32,
//                     child: Container(
//                       width: 2,
//                       height: 91,
//                       color: AppColors.neutral_200,
//                     ),
//                   )
//                   : Container(),
//             ],
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(width: 1, color: AppColors.neutral_200),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.innerShadow.withValues(alpha: 0.13),
//                     offset: const Offset(0, 4),
//                     spreadRadius: 0,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       AutoSizeText(
//                         "Describe people",
//                         style: AppTextStyle.nunito18W700.copyWith(
//                           color:
//                               isCompleted
//                                   ? AppColors.neutral_500
//                                   : AppColors.neutral_300,
//                         ),
//                       ),
//                       SvgIcon(
//                         assetPath: AppIcons.boldPlay,
//                         size: 24,
//                         color:
//                             isCompleted
//                                 ? AppColors.neutral_500
//                                 : AppColors.neutral_300,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       AutoSizeText(
//                         AppLocalizations.of(context)!.amountOfWords(1),
//                         style: AppTextStyle.nunito16W700.copyWith(
//                           color: AppColors.primary,
//                         ),
//                       ),
//                       AutoSizeText(
//                         AppLocalizations.of(context)!.hskLevel(1),
//                         style: AppTextStyle.nunito12W600.copyWith(
//                           color:
//                               isCompleted
//                                   ? AppColors.textPrimary
//                                   : AppColors.neutral_300,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   LinearProgressIndicator(
//                     minHeight: 8,
//                     value: 0.5,
//                     backgroundColor: AppColors.neutral_200,
//                     borderRadius: BorderRadius.circular(30),
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       AppColors.primary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
