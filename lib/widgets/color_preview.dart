import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class ColorPreview extends StatelessWidget {
  const ColorPreview({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = Provider.of<ColorProvider>(context).color;

    return Container(
      height: 150,
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.black),
      ),
      child: Center(
        child: Text(
          'RGB(${(color.red * 255).round().clamp(0, 255)}, ${(color.green * 255).round().clamp(0, 255)}, ${(color.blue * 255).round().clamp(0, 255)})',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}