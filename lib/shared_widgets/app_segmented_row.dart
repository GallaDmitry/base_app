import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

class AppSegmentedRow extends StatefulWidget {
  final List<String> labels;
  final Function(int) onTap;
  final int? initialIndex;

  const AppSegmentedRow({
    super.key,
    required this.labels,
    required this.onTap,
    this.initialIndex,
  });

  @override
  State<AppSegmentedRow> createState() => _AppSegmentedRowState();
}

class _AppSegmentedRowState extends State<AppSegmentedRow> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 6,
      children: widget.labels
          .map(
            (label) => Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () {
                  setState(() {
                    selectedIndex = widget.labels.indexOf(label);
                  });
                  widget.onTap(selectedIndex);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: Sizes.p8,
                    horizontal: Sizes.p8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: selectedIndex == widget.labels.indexOf(label)
                        ? context.colors.primary.withAlpha(25)
                        : context.colors.secondary,
                  ),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: selectedIndex == widget.labels.indexOf(label)
                          ? context.colors.primary
                          : null,
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class ChipButton extends StatelessWidget {
  final String label;
  final bool selected;
  final Function onTap;

  const ChipButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => onTap(),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: Sizes.p8,
          horizontal: Sizes.p8,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: selected
              ? context.colors.primary.withAlpha(25)
              : context.colors.secondary,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          style: context.textTheme.bodyMedium?.copyWith(
            color: selected ? context.colors.primary : null,
          ),
        ),
      ),
    );
  }
}
