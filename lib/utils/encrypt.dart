import 'dart:convert';

import 'package:flutter/services.dart';

class Encrypt {
  String generatePassword(String key) {
    Uint8List bytes = Uint8List.fromList(utf8.encode(key));

    Uint8List shiftedBytes = Uint8List(bytes.length);
    for (int i = 0; i < bytes.length; i++) {
      shiftedBytes[i] = (bytes[i] << 2) & 0xFF;
    }

    String encodeKey = base64Encode(shiftedBytes);
    return encodeKey;
  }
}
