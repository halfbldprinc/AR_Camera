import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../widgets/draggable_resizable_rotatable.dart';


class CameraScreen extends StatefulWidget {
  final File overlayImage;
  final double initialScale;
  final double initialRotation;
  final Offset initialPosition;

  const CameraScreen({
    super.key,
    required this.overlayImage,
    this.initialScale = 1.0,
    this.initialRotation = 0.0,
    this.initialPosition = Offset.zero,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isInitialized = false;
  bool _showGrid = false;
  bool _showControls = true;
  final GlobalKey _repaintBoundaryKey = GlobalKey();

  double _overlayScale = 1.0;
  double _overlayRotation = 0.0;
  Offset _overlayPosition = Offset.zero;
  double _overlayOpacity = 1.0;

  @override
  void initState() {
    super.initState();
    _overlayScale = widget.initialScale;
    _overlayRotation = widget.initialRotation;
    _overlayPosition = widget.initialPosition;
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission is required')),
        );
        Navigator.pop(context);
      }
      return;
    }

    try {
      _cameras = await availableCameras();
      if (_cameras!.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No cameras found')),
          );
          Navigator.pop(context);
        }
        return;
      }
      _cameraController = CameraController(
        _cameras![0],
        ResolutionPreset.high,
        enableAudio: false,
      );
      await _cameraController!.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Camera error: $e')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: Stack(
        children: [
          RepaintBoundary(
            key: _repaintBoundaryKey,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(24)),
                    child: CameraPreview(_cameraController!),
                  ),
                ),
                if (_showGrid)
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _GridPainter(),
                    ),
                  ),
                DraggableResizableRotatable(
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _overlayOpacity,
                    child: Image.file(widget.overlayImage),
                  ),
                  initialScale: _overlayScale,
                  initialRotation: _overlayRotation,
                  initialPosition: _overlayPosition,
                  onTransformChanged: (scale, rotation, position) {
                    if (_overlayScale != scale || _overlayRotation != rotation || _overlayPosition != position) {
                      setState(() {
                        _overlayScale = scale;
                        _overlayRotation = rotation;
                        _overlayPosition = position;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          SafeArea(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _showControls
                  ? Column(
                      key: const ValueKey('controls'),
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back, color: Colors.deepPurple),
                                onPressed: () => Navigator.pop(context),
                              ),
                              const Text(
                                'AR Drawing Helper',
                                style: TextStyle(
                                  color: Colors.deepPurple,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.info_outline, color: Colors.deepPurple),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: const Text('How to Use'),
                                      content: const Text(
                                        'Project the AR image on the camera. Drag, pinch, and rotate the overlay to fit your paper. Use the grid for guidance. Trace the lines on your paper by following the overlay. No photo capture needed!',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(ctx),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(Radius.circular(16)),
                              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.opacity, color: Colors.deepPurple),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Slider(
                                        value: _overlayOpacity,
                                        min: 0.0,
                                        max: 1.0,
                                        divisions: 10,
                                        label: (_overlayOpacity * 100).toStringAsFixed(0),
                                        activeColor: Colors.deepPurple,
                                        inactiveColor: Colors.deepPurpleAccent,
                                        onChanged: (value) {
                                          if (_overlayOpacity != value) {
                                            setState(() {
                                              _overlayOpacity = value;
                                            });
                                          }
                                        },
                                      ),
                                    ),
                                    Text('${(_overlayOpacity * 100).toStringAsFixed(0)}%',
                                        style: const TextStyle(color: Colors.deepPurple)),
                                    const SizedBox(width: 20),
                                    IconButton(
                                      icon: Icon(_showGrid ? Icons.grid_on : Icons.grid_off, color: Colors.deepPurple),
                                      tooltip: 'Toggle grid',
                                      onPressed: () {
                                        setState(() {
                                          _showGrid = !_showGrid;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(Radius.circular(16)),
                              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                            child: const Text(
                              'Drag, pinch, and rotate the overlay to fit your paper. Use the grid for guidance. Trace the lines on your paper by following the overlay.',
                              style: TextStyle(color: Colors.deepPurple, fontSize: 14),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const Spacer(),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ),
          Positioned(
            right: 18,
            bottom: 24,
            child: FloatingActionButton(
              backgroundColor: Colors.deepPurple,
              child: Icon(_showControls ? Icons.visibility_off : Icons.visibility, color: Colors.white),
              onPressed: () {
                setState(() {
                  _showControls = !_showControls;
                });
              },
              tooltip: _showControls ? 'Hide controls' : 'Show controls',
            ),
          ),
        ],
      ),
    );
  }
}

// Grid painter for drawing guidance
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.deepPurple.withOpacity(0.15)
      ..strokeWidth = 1;
    const gridCount = 8;
    final stepX = size.width / gridCount;
    final stepY = size.height / gridCount;
    for (int i = 1; i < gridCount; i++) {
      canvas.drawLine(Offset(i * stepX, 0), Offset(i * stepX, size.height), paint);
      canvas.drawLine(Offset(0, i * stepY), Offset(size.width, i * stepY), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
