import 'dart:io';
import 'package:image/image.dart' as img;

Future<File> fastPencilDrawing(File imageFile) async {
  final bytes = await imageFile.readAsBytes();
  final original = img.decodeImage(bytes);
  if (original == null) throw Exception('Invalid image');

  // Fast grayscale
  final gray = img.grayscale(original);

  // Fast invert
  img.invert(gray);

  // Fast blur (box blur)
  final blurred = img.gaussianBlur(gray, radius: 2);

  final resultBytes = img.encodePng(blurred);
  final outPath = imageFile.parent.path + '/fast_pencil_' + imageFile.uri.pathSegments.last;
  final outFile = File(outPath);
  await outFile.writeAsBytes(resultBytes);
  return outFile;
}
