import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class TranslateText extends StatelessWidget {
  final String inputText;

  const TranslateText({super.key, required this.inputText});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Translation>(
      future: GoogleTranslator().translate(inputText, from: 'vi', to: 'zh-cn'),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text("Error: ${snapshot.error}");
        } else {
          return Text(
            snapshot.data?.text ?? '',
          );
        }
      },
    );
  }
}
