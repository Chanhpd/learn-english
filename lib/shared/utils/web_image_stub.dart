import 'package:flutter/widgets.dart';

/// Stub implementation for non-web platforms
class WebImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const WebImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    // This should never be called on non-web platforms
    throw UnsupportedError('WebImage is only supported on web platform');
  }
}
