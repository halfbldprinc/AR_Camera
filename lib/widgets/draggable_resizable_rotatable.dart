import 'package:flutter/material.dart';

class DraggableResizableRotatable extends StatefulWidget {
  final Widget child;
  final double initialScale;
  final double initialRotation;
  final Offset initialPosition;
  final Function(double scale, double rotation, Offset position)? onTransformChanged;

  const DraggableResizableRotatable({
    super.key,
    required this.child,
    this.initialScale = 1.0,
    this.initialRotation = 0.0,
    this.initialPosition = Offset.zero,
    this.onTransformChanged,
  });

  @override
  State<DraggableResizableRotatable> createState() => _DraggableResizableRotatableState();
}

class _DraggableResizableRotatableState extends State<DraggableResizableRotatable> {
  late double _scale;
  late double _rotation;
  late Offset _position;
  double _baseScale = 1.0;
  double _baseRotation = 0.0;

  @override
  void initState() {
    super.initState();
    _scale = widget.initialScale;
    _rotation = widget.initialRotation;
    _position = widget.initialPosition;
  }

  void _notify() => widget.onTransformChanged?.call(_scale, _rotation, _position);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Positioned(
      left: size.width / 2 + _position.dx,
      top: size.height / 2 + _position.dy,
      child: GestureDetector(
        onScaleStart: (_) {
          _baseScale = _scale;
          _baseRotation = _rotation;
        },
        onScaleUpdate: (details) {
          final newScale = (_baseScale * details.scale).clamp(0.1, 5.0);
          final newRotation = _baseRotation + details.rotation;
          final newPosition = Offset(_position.dx + details.focalPointDelta.dx, _position.dy + details.focalPointDelta.dy);
          if (newScale != _scale || newRotation != _rotation || newPosition != _position) {
            setState(() {
              _scale = newScale;
              _rotation = newRotation;
              _position = newPosition;
            });
            _notify();
          }
        },
        child: Transform.translate(
          offset: const Offset(-50, -50),
          child: Transform.rotate(
            angle: _rotation,
            child: Transform.scale(
              scale: _scale,
              child: Container(
                decoration: const BoxDecoration(
                  border: Border.fromBorderSide(BorderSide(color: Color(0x33FFFFFF), width: 2)),
                ),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
