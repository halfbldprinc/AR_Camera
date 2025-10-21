import 'package:flutter/material.dart';
import 'screens/image_selection_screen.dart';

void main() {
  runApp(const ARCameraApp());
}

class ARCameraApp extends StatelessWidget {
  const ARCameraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AR Camera Overlay',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ImageSelectionScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
