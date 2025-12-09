import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/color_provider.dart';
import 'widgets/rgb_sliders.dart';
import 'widgets/color_preview.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RGB Picker',
      home: Scaffold(
        appBar: AppBar(title: const Text('Підбір кольору RGB')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              RGBSliders(),
              ColorPreview(),
            ],
          ),
        ),
      ),
    );
  }
}

