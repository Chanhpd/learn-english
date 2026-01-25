import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Helper class for capturing canvas images
/// Used for handwriting scoring
class CanvasImageHelper {
  /// Capture image from a widget with RepaintBoundary
  /// Returns PNG image as Uint8List
  static Future<Uint8List> captureFromKey(GlobalKey key) async {
    try {
      final RenderRepaintBoundary boundary =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;

      final ui.Image image = await boundary.toImage(pixelRatio: 1.0);
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (byteData == null) {
        throw Exception('Failed to convert image to byte data');
      }

      return byteData.buffer.asUint8List();
    } catch (e) {
      throw Exception('Failed to capture canvas: $e');
    }
  }

  /// Capture image from a widget without RepaintBoundary
  /// Creates a temporary RepaintBoundary
  static Future<Uint8List> captureFromWidget(
    Widget widget, {
    Size? size,
    double pixelRatio = 1.0,
  }) async {
    try {
      final RenderRepaintBoundary repaintBoundary = RenderRepaintBoundary();

      final RenderView renderView = RenderView(
        view: ui.PlatformDispatcher.instance.views.first,
        child: RenderPositionedBox(
          alignment: Alignment.center,
          child: repaintBoundary,
        ),
        configuration: ViewConfiguration(
          devicePixelRatio: pixelRatio,
        ),
      );

      final PipelineOwner pipelineOwner = PipelineOwner();
      final BuildOwner buildOwner = BuildOwner(
        focusManager: FocusManager(),
      );

      pipelineOwner.rootNode = renderView;
      renderView.prepareInitialFrame();

      final RenderObjectToWidgetElement<RenderBox> rootElement =
          RenderObjectToWidgetAdapter<RenderBox>(
        container: repaintBoundary,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: widget,
        ),
      ).attachToRenderTree(buildOwner);

      buildOwner.buildScope(rootElement);
      buildOwner.finalizeTree();

      pipelineOwner.flushLayout();
      pipelineOwner.flushCompositingBits();
      pipelineOwner.flushPaint();

      final ui.Image image = await repaintBoundary.toImage(
        pixelRatio: pixelRatio,
      );
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (byteData == null) {
        throw Exception('Failed to convert widget to byte data');
      }

      return byteData.buffer.asUint8List();
    } catch (e) {
      throw Exception('Failed to capture widget: $e');
    }
  }
}
