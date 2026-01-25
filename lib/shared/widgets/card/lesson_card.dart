// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import '../../commons/app_colors.dart';
// import '../../commons/app_text_style.dart';
//
// class LessonCard extends StatelessWidget {
//   final String imageUrl;
//   final String title;
//   final String description;
//   final int progress;
//   final int? total;
//   const LessonCard({
//     super.key,
//     required this.imageUrl,
//     required this.title,
//     required this.description,
//     this.progress = 0,
//     this.total,
//   });
//
//   bool get _isNetworkImage =>
//       imageUrl.startsWith('http://') || imageUrl.startsWith('https://');
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(32),
//         border: Border.all(color: AppColors.outline),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 16,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Column(
//             children: <Widget>[
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(24),
//                 child: _isNetworkImage
//                     ? CachedNetworkImage(
//                         imageUrl: imageUrl,
//                         width: 110,
//                         height: 132,
//                         fit: BoxFit.cover,
//                         placeholder: (context, url) => Container(
//                           width: 110,
//                           height: 132,
//                           color: AppColors.neutral_200,
//                           child: const Center(
//                             child: SizedBox(
//                               width: 24,
//                               height: 24,
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2,
//                               ),
//                             ),
//                           ),
//                         ),
//                         errorWidget: (context, url, error) => Container(
//                           width: 110,
//                           height: 132,
//                           color: AppColors.neutral_200,
//                           child: const Icon(
//                             Icons.image_not_supported,
//                             color: AppColors.neutral_400,
//                             size: 32,
//                           ),
//                         ),
//                       )
//                     : Image.asset(
//                         imageUrl,
//                         width: 110,
//                         height: 132,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             width: 110,
//                             height: 132,
//                             color: AppColors.neutral_200,
//                             child: const Icon(
//                               Icons.image_not_supported,
//                               color: AppColors.neutral_400,
//                               size: 32,
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: <Widget>[
//                 AutoSizeText(
//                   title,
//                   style: AppTextStyle.nunito18W700.copyWith(
//                     color: AppColors.neutral_500,
//                   ),
//                   minFontSize: 14,
//                 ),
//                 const SizedBox(height: 2),
//                 AutoSizeText(
//                   description,
//                   style: AppTextStyle.nunito14W400.copyWith(
//                     color: AppColors.neutral_400,
//                   ),
//                   minFontSize: 12,
//                 ),
//                 const SizedBox(height: 12),
//                 if (total != null)
//                   AutoSizeText.rich(
//                     TextSpan(
//                       text: "$progress/$total",
//                       style: AppTextStyle.nunito16W700.copyWith(
//                         color: AppColors.neutral_500,
//                       ),
//                       children: <TextSpan>[
//                         TextSpan(
//                           text: " Words",
//                           style: AppTextStyle.nunito14W600.copyWith(
//                             color: AppColors.neutral_300,
//                           ),
//                         ),
//                       ],
//                     ),
//                     minFontSize: 12,
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
