import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

class AppSlider extends StatefulWidget {
  final int divisions;
  final List<String> labels;

  const AppSlider({
    super.key,
    required this.divisions,
    required this.labels,
  });

  @override
  State createState() => _AppSliderState();
}

class _AppSliderState extends State<AppSlider> {
  double _currentSliderValue = 1;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: context.colors.primary.withOpacity(.5),
        inactiveTrackColor: context.colors.primary.withOpacity(.15),
        trackHeight: 7.0,
        thumbColor: context.colors.primary,
        activeTickMarkColor: context.colors.primary,
        inactiveTickMarkColor: context.colors.primary.withOpacity(.7),
      ),
      child: Slider(
        value: _currentSliderValue,
        min: 1,
        max: widget.divisions.toDouble() + 1,
        divisions: widget.divisions,
        label: widget.labels[_currentSliderValue.toInt() - 1],
        onChanged: (double value) {
          setState(
            () {
              _currentSliderValue = value;
            },
          );
        },
      ),
    );
  }
}
