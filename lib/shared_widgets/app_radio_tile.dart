import 'package:flutter/material.dart';

import 'app_text.dart';

class AppRadioTile<T> extends StatelessWidget {
  final String text;
  final String? subText;
  final T groupValue;
  final T value;
  final Function(T) onChanged;

  const AppRadioTile({
    super.key,
    required this.text,
    this.subText,
    required this.groupValue,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(value),
      child: Row(
        children: [
          Radio<T>(
            groupValue: groupValue,
            value: value,
            onChanged: (_) => onChanged(value),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextBm(text),
                Visibility(
                  visible: subText != null,
                  child: AppTextAs(subText ?? ''),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
