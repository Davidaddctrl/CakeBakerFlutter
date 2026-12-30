import 'dart:ui' as ui;
import 'package:cake_baker/utils/image.dart';
import 'package:flutter/services.dart';

sealed class ImageThemeData {
  final ui.FilterQuality filterQuality;
  Future<ui.Image?> load();

  ImageThemeData({required this.filterQuality});
}

class AssetImageData extends ImageThemeData {
  final String path;

  AssetImageData({required this.path, required super.filterQuality});

  @override
  Future<ui.Image?> load() async {
    final ByteData data;
    try {
      data = await rootBundle.load(path);
    } catch (_) {
      return null;
    }

    return decodeImage(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }
}

class ByteImageData extends ImageThemeData {
  final Uint8List bytes;

  ByteImageData({required this.bytes, required super.filterQuality});

  @override
  Future<ui.Image?> load() async {
    return decodeImage(bytes);
  }
}
