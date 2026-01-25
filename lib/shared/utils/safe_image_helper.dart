import 'dart:io';
import 'package:flutter/material.dart';

Widget buildSafeImageFile({
  required String imagePath,
  required double? height,
  required double? width,
  BoxFit fit = BoxFit.cover,
  Widget? errorWidget,
}) {
  debugPrint('🖼️ Building safe image for: $imagePath');

  final file = File(imagePath);
  if (!file.existsSync()) {
    debugPrint('❌ File does not exist: $imagePath');
    return errorWidget ?? const Icon(Icons.image_not_supported);
  }

  debugPrint('✅ File exists, creating Image.file widget');

  return Image.file(
    file,
    height: height,
    width: width,
    fit: fit,
    errorBuilder: (context, error, stackTrace) {
      debugPrint('🚨 Image.file() failed to load:');
      debugPrint('  Path: $imagePath');
      debugPrint('  Error: $error');
      debugPrint('  StackTrace: $stackTrace');

      // Try to provide more detailed error info
      final fileInfo = file.statSync();
      debugPrint('  File size: ${fileInfo.size} bytes');
      debugPrint('  Modified: ${fileInfo.modified}');

      return errorWidget ??
          Container(
            height: height,
            width: width,
            color: Colors.grey[300],
            child: const Icon(Icons.image_not_supported, color: Colors.grey),
          );
    },
  );
}
