import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class RGBSliders extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorProvider = Provider.of<ColorProvider>(context);

    return Column(
      children: [
        Slider(
          value: colorProvider.red.toDouble(),
          min: 0,
          max: 255,
          label: 'Red',
          activeColor: Colors.red,
          onChanged: (value) => colorProvider.updateRed(value.toInt()),
        ),
        Slider(
          value: colorProvider.green.toDouble(),
          min: 0,
          max: 255,
          label: 'Green',
          activeColor: Colors.green,
          onChanged: (value) => colorProvider.updateGreen(value.toInt()),
        ),
        Slider(
          value: colorProvider.blue.toDouble(),
          min: 0,
          max: 255,
          label: 'Blue',
          activeColor: Colors.blue,
          onChanged: (value) => colorProvider.updateBlue(value.toInt()),
        ),
      ],
    );
  }
}