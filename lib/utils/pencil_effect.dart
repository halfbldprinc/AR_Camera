import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

Future<File> convertToPencilDrawing(File imageFile) async {
  final bytes = await imageFile.readAsBytes();
  final original = img.decodeImage(bytes);
  if (original == null) throw Exception('Invalid image');

  final gray = img.grayscale(original);

  final inverted = img.Image(width: gray.width, height: gray.height);
  for (var y = 0; y < gray.height; y++) {
    for (var x = 0; x < gray.width; x++) {
      final pixel = gray.getPixel(x, y);
      final grayValue = pixel.r.toInt();
      final invertedValue = 255 - grayValue;
      inverted.setPixelRgb(x, y, invertedValue, invertedValue, invertedValue);
    }
  }

  final blurred = img.gaussianBlur(inverted, radius: 15);

  final result = img.Image(width: gray.width, height: gray.height);
  
  for (var y = 0; y < gray.height; y++) {
    for (var x = 0; x < gray.width; x++) {
      final grayPixel = gray.getPixel(x, y);
      final blurPixel = blurred.getPixel(x, y);
      
      final grayValue = grayPixel.r.toInt();
      final blurValue = blurPixel.r.toInt();
      
      var dodgeValue = 255;
      final denominator = 255 - blurValue;
      if (denominator > 0) {
        dodgeValue = ((grayValue * 256) / (denominator + 1)).toInt();
        if (dodgeValue > 255) dodgeValue = 255;
      }
      
      result.setPixelRgb(x, y, dodgeValue, dodgeValue, dodgeValue);
    }
  }

  final enhanced = img.adjustColor(result, contrast: 1.1, brightness: 1.05);

  final resultBytes = img.encodePng(enhanced);
  final outPath = '${imageFile.parent.path}/pencil_${imageFile.uri.pathSegments.last}';
  final outFile = File(outPath);
  await outFile.writeAsBytes(resultBytes);
  return outFile;
}

Future<File> removeBackground(File imageFile, Color backgroundColor) async {
  final bytes = await imageFile.readAsBytes();
  final original = img.decodeImage(bytes);
  if (original == null) throw Exception('Invalid image');

  final result = img.Image(width: original.width, height: original.height);
  
  const tolerance = 40;
  final targetR = backgroundColor.red;
  final targetG = backgroundColor.green;
  final targetB = backgroundColor.blue;

  for (var y = 0; y < original.height; y++) {
    for (var x = 0; x < original.width; x++) {
      final pixel = original.getPixel(x, y);
      final r = pixel.r.toInt();
      final g = pixel.g.toInt();
      final b = pixel.b.toInt();
      
      final diff = ((r - targetR).abs() + (g - targetG).abs() + (b - targetB).abs()) / 3;
      
      if (diff < tolerance) {
        result.setPixelRgba(x, y, 0, 0, 0, 0);
      } else {
        result.setPixelRgba(x, y, r, g, b, pixel.a.toInt());
      }
    }
  }

  final resultBytes = img.encodePng(result);
  final outPath = '${imageFile.parent.path}/nobg_${imageFile.uri.pathSegments.last.replaceAll('.jpg', '.png')}';
  final outFile = File(outPath);
  await outFile.writeAsBytes(resultBytes);
  return outFile;
}
