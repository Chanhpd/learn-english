// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../commons/app_colors.dart';
// import '../../commons/app_colors.dart';
// import '../../commons/app_text_style.dart';
// import '../../../presentation/pages/home/vocabulary_select_game/vocabulary_select_game_cubit.dart';
// import '../../../presentation/pages/home/vocabulary_select_game/vocabulary_select_game_state.dart';
//
// class GameOptionCard extends StatelessWidget {
//   final GameType gameType;
//
//   const GameOptionCard({super.key, required this.gameType});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<GameSelectionCubit, GameSelectionState>(
//       builder: (context, state) {
//         final isSelected = state.selectedGame == gameType;
//         return GestureDetector(
//           onTap: () {
//             context.read<GameSelectionCubit>().selectGame(gameType);
//           },
//           child: Container(
//             decoration: BoxDecoration(
//               color: isSelected ? AppColors.secondary_100 : Colors.white,
//               borderRadius: BorderRadius.circular(24),
//               border:
//                   isSelected
//                       ? Border.all(color: AppColors.secondary_500, width: 2)
//                       : Border.all(color: AppColors.outline, width: 2),
//             ),
//             padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//             child: Row(
//               children: [
//                 gameType.getIcon(context),
//                 const SizedBox(width: 16),
//                 Text(
//                   gameType.getLocalizedName(context),
//                   style: AppTextStyle.nunito18W700,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
