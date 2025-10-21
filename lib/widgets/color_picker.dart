import 'package:flutter/material.dart';

class SimpleColorPicker extends StatelessWidget {
  final Color selectedColor;
  final ValueChanged<Color> onColorChanged;
  final List<Color> colors;

  const SimpleColorPicker({
    super.key,
    required this.selectedColor,
    required this.onColorChanged,
    this.colors = const [
      Colors.deepPurple,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.red,
      Colors.black,
      Colors.white,
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: colors.map((color) {
        final isSelected = color.value == selectedColor.value;
        return GestureDetector(
          onTap: () => onColorChanged(color),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: isSelected ? 36 : 28,
            height: isSelected ? 36 : 28,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.deepPurple, width: 3)
                  : Border.all(color: Colors.grey.shade300, width: 1),
              boxShadow: isSelected
                  ? [BoxShadow(color: Colors.deepPurple.withOpacity(0.2), blurRadius: 8)]
                  : [],
            ),
          ),
        );
      }).toList(),
    );
  }
}
