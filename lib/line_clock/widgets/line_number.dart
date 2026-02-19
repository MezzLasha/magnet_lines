import 'package:flutter/material.dart';
import 'package:magnet_lines/line_clock/constants.dart';
import 'package:magnet_lines/line_clock/widgets/number_part_widget.dart';

class LineNumber extends StatelessWidget {
  const LineNumber({super.key, required this.number});

  final int number;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: List.generate(
      6,
      (row) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          4,
          (col) => Padding(
            padding: const EdgeInsets.all(1),
            child: NumberPartWidget(
              angleIdentifier: LineClockConstants.numbers[number]![row][col],
            ),
          ),
        ),
      ),
    ),
  );
}
