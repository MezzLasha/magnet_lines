import 'dart:math';

import 'package:flutter/material.dart';
import 'package:magnet_lines/line_clock/constants.dart';

class NumberPartWidget extends StatelessWidget {
  NumberPartWidget({
    super.key,
    required String angleIdentifier,
  }) {
    final a = LineClockConstants.angles[angleIdentifier];
    angle1 = a![0];
    angle2 = a[1];
  }

  late final int angle1;
  late final int angle2;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return Material(
      color: colorScheme.surfaceContainerLow,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(4)),
      child: SizedBox(
        width: 20,
        height: 20,
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: pi / 180 * angle1),
              duration: const Duration(milliseconds: 500),
              curve: Easing.standard,
              builder: (context, value, child) => Transform.rotate(
                angle: value,
                alignment: Alignment.centerLeft,
                child: child,
              ),
              child: Container(
                height: 2,
                width: 10,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: pi / 180 * angle2),
              duration: const Duration(milliseconds: 500),
              curve: Easing.standard,
              builder: (context, value, child) => Transform.rotate(
                angle: value,
                alignment: Alignment.centerLeft,
                child: child,
              ),
              child: Container(
                height: 2,
                width: 10,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
