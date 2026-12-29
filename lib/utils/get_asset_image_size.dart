import 'package:flutter/services.dart';
import 'package:flutter/painting.dart';

Future<Size> getAssetImageSize(String assetPath) async {
  final data = await rootBundle.load(assetPath);
  final image = await decodeImageFromList(
    data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
  );
  final size = Size(image.width.toDouble(), image.height.toDouble());
  image.dispose();
  return size;
}