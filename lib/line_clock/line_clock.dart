import 'dart:async';

import 'package:flutter/material.dart';
import 'package:magnet_lines/line_clock/widgets/line_number.dart';

class LineClock extends StatefulWidget {
  const LineClock({super.key});

  @override
  State<LineClock> createState() => _LineClockState();
}

class _LineClockState extends State<LineClock> with SingleTickerProviderStateMixin {
  DateTime _now = DateTime.now();
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      // hour
      LineNumber(number: _now.hour ~/ 10),
      LineNumber(number: _now.hour % 10),
      SizedBox(width: 20),
      // minute
      LineNumber(number: _now.minute ~/ 10),
      LineNumber(number: _now.minute % 10),
      SizedBox(width: 20),
      // second
      LineNumber(number: _now.second ~/ 10),
      LineNumber(number: _now.second % 10),
    ],
  );
}
