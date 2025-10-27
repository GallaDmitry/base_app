import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/cupertino.dart';

class AppPicker extends StatefulWidget {
  final List<Widget> children;
  final int startingValue;
  final String label;
  final Function onSelectedItemChanged;

  const AppPicker({
    super.key,
    required this.children,
    required this.startingValue,
    required this.label,
    required this.onSelectedItemChanged,
  });

  @override
  State<AppPicker> createState() => _AppPickerState();
}

class _AppPickerState extends State<AppPicker> {
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = FixedExtentScrollController(
      initialItem: widget.startingValue,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 80.0,
          width: 100.0,
          child: CupertinoPicker(
            scrollController: _scrollController,
            looping: true,
            useMagnifier: true,
            magnification: 1.2,
            diameterRatio: 2,
            itemExtent: 24.0,
            squeeze: 0.9,
            selectionOverlay: Container(
              decoration: BoxDecoration(
                color: context.colors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            onSelectedItemChanged: (value) {
              widget.onSelectedItemChanged(value);
            },
            children: widget.children,
          ),
        ),
        Visibility(
          visible: widget.label.isNotEmpty,
          child: Padding(
            padding: const EdgeInsets.only(top:8.0),
            child: Text(
              widget.label,
              style: context.textTheme.bodySmall!.copyWith(
                color: context.colors.onTertiaryContainer,
              ),
            ),
          ),
        )
      ],
    );
  }
}
