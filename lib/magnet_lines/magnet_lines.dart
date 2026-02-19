import 'dart:math';

import 'package:flutter/material.dart';

class MagnetLines extends StatefulWidget {
  const MagnetLines({super.key});

  @override
  State<MagnetLines> createState() => _MagnetLinesState();
}

class _MagnetLinesState extends State<MagnetLines> with SingleTickerProviderStateMixin {
  final _localOffset = ValueNotifier<Offset>(Offset.zero);
  late final _animationController = AnimationController(duration: const Duration(milliseconds: 250), vsync: this);
  late final _animation = CurvedAnimation(
    parent: _animationController,
    curve: Easing.standard,
    reverseCurve: Easing.standard.flipped,
  );

  @override
  void dispose() {
    _localOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return MouseRegion(
      onEnter: (event) => _animationController.forward(),
      onHover: (event) => _localOffset.value = event.localPosition,
      onExit: (event) => _animationController.reverse(),
      child: ListenableBuilder(
        listenable: Listenable.merge([_localOffset, _animationController]),
        builder: (context, child) => Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            12,
            (row) => Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                12,
                (col) {
                  final itemPosition = Offset(col * 20, row * 20);
                  final itemRotation = atan2(
                    itemPosition.dy - _localOffset.value.dy,
                    itemPosition.dx - _localOffset.value.dx,
                  );
                  return Transform.rotate(
                    angle: (itemRotation - pi / 2) * _animation.value,
                    child: child,
                  );
                },
              ),
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: Material(
            color: colorScheme.surfaceContainerLow,
            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(4)),
            child: SizedBox(
              width: 20,
              height: 20,
              child: Center(
                child: Container(
                  height: 2,
                  width: 20,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
