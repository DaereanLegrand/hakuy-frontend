import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui' as ui show instantiateImageCodec, ImageByteFormat;

import 'package:image/image.dart' as img;

class ImageProcessor {
  ImageProcessor._();

  static const int maxDimension = 1920;
  static const int jpegQuality = 80;

  /// Processes image bytes to JPEG, resizing to [maxDimension].
  ///
  /// Strategy — isolate-first with graceful fallback:
  /// 1. Try pure Dart [img] decoding in a worker isolate (off main thread).
  ///    Handles JPEG, PNG, WebP, and any future format [img] learns.
  /// 2. If [img] fails (returns null), fall back to Flutter's codec on
  ///    the main thread (required for HEIC on iOS/macOS).
  /// 3. Resize/encode always runs in the isolate, even on the fallback path.
  static Future<Uint8List> processToJpeg({
    required Uint8List bytes,
    required String ext,
  }) async {
    final result = await Isolate.run<Uint8List?>(() {
      try {
        final decoded = img.decodeImage(bytes);
        if (decoded != null) return _compress(decoded);
      } catch (_) {}
      return null;
    });

    if (result != null) return result;

    return _processWithFlutterCodec(bytes);
  }

  /// Fallback: Flutter codec (main thread) for formats the pure Dart
  /// decoder can't handle (HEIC). Resize/encode still runs in isolate.
  static Future<Uint8List> _processWithFlutterCodec(Uint8List bytes) async {
    try {
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final uiImage = frame.image;
      final rgba = await uiImage.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      );
      if (rgba == null) {
        throw ArgumentError('Failed to read pixel data via Flutter codec');
      }
      final w = uiImage.width;
      final h = uiImage.height;
      final rawBytes = rgba.buffer.asUint8List();

      return Isolate.run(() {
        final image = img.Image.fromBytes(
          width: w,
          height: h,
          bytes: rawBytes.buffer,
          numChannels: 4,
        );
        return _compress(image);
      });
    } catch (e) {
      throw ArgumentError('Image decode failed: $e');
    }
  }

  /// Resize (if needed) and encode to JPEG.
  static Uint8List _compress(img.Image src) {
    final scale = (src.width > src.height)
        ? maxDimension / src.width
        : maxDimension / src.height;
    if (scale < 1) {
      final resized = img.copyResize(src,
        width: (src.width * scale).round(),
        height: (src.height * scale).round(),
      );
      return Uint8List.fromList(img.encodeJpg(resized, quality: jpegQuality));
    }
    return Uint8List.fromList(img.encodeJpg(src, quality: jpegQuality));
  }
}
