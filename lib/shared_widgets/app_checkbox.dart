import 'package:flutter/material.dart';

class AppCheckbox extends StatelessWidget {
  final bool isChecked;
  const AppCheckbox({super.key, required this.isChecked});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 15,
      height: 15,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: isChecked? Theme.of(context).colorScheme.primary :Theme.of(context).colorScheme.primaryContainer,
        border: Border.all(color: Theme.of(context).colorScheme.onPrimaryContainer),
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
