import 'package:flutter/material.dart';
import 'package:magnet_lines/magnet_lines/magnet_lines.dart';

import 'line_clock/line_clock.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.red)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Column(
                spacing: 80,
                mainAxisSize: MainAxisSize.min,
                children: [
                  LineClock(),
                  MagnetLines(),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
