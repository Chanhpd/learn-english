// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import '../../../commons/app_colors.dart';
// import '../../../generated/l10n/app_localizations.dart';
// import '../../commons/app_colors.dart';
// import '../../commons/app_images.dart';
// import '../../commons/app_text_style.dart';
// import '../../../l10n/generated/app_localizations.dart';
//
// class GuaranteedLearningCard extends StatelessWidget {
//   const GuaranteedLearningCard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.neutral_100,
//         borderRadius: BorderRadius.circular(24),
//       ),
//       child: Row(
//         children: [
//           SvgPicture.asset(AppImages.lessonHome),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 AutoSizeText(
//                   AppLocalizations.of(context)!.guaranteedLearning,
//                   style: AppTextStyle.nunito18W700,
//                   maxLines: 1,
//                 ),
//                 AutoSizeText(
//                   AppLocalizations.of(context)!.guaranteedLearningDescription,
//                   maxLines: 2,
//                   style: AppTextStyle.nunito14W600.copyWith(
//                     color: AppColors.neutral_300,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
