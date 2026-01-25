import 'package:flutter/material.dart';

class CircleNextButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CircleNextButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: const Image(
        image: AssetImage('assets/images/button_next.png'),
        width: 80,
        height: 80,
        fit: BoxFit.cover,
      ),
    );
  }
}
