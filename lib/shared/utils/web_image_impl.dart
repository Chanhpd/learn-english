// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui;

import 'package:flutter/widgets.dart';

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
    final viewType = 'web-img-${url.hashCode}';

    ui.platformViewRegistry.registerViewFactory(
      viewType,
      (int viewId) {
        final img = html.ImageElement()
          ..src = url
          ..style.width = '100%'
          ..style.height = '100%'
          ..style.objectFit = fit.name;
        return img;
      },
    );

    return HtmlElementView(viewType: viewType);
  }
}
