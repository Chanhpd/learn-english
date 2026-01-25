import 'package:flutter/material.dart';

import '../../../commons/app_images.dart';

class DecorationBackground extends StatelessWidget {
  const DecorationBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.26,
      // Reduced to just cover header + daily lesson card
      decoration: BoxDecoration(
        // color: Color(0xFF75C9CC), // Dark cyan
        image: DecorationImage(
          image: AssetImage(AppImages.decor2),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
    );
  }
}
