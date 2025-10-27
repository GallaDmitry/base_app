import 'package:flutter/material.dart';
import '../utils/theme/colors.dart';

class AppCounter extends StatefulWidget {
  final Color? iconColor;
  final Color? textColor;
  final double? initialValue;
  final Function onChanged;
  const AppCounter({super.key, this.iconColor, this.textColor, this.initialValue = 1, required this.onChanged});

  @override
  State<AppCounter> createState() => _AppCounterState();
}

class _AppCounterState extends State<AppCounter> {
  late double _quantity;
  final TextEditingController _quantityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialValue?? 1;
    _quantityController.text = widget.initialValue.toString();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
            key: const Key('minusQuantity'),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onPressed: (){
              if(_quantity > 1){
                setState(() {
                  _quantity--;
                  _quantityController.text = _quantity.toString();
                  widget.onChanged(_quantity);
                });
              }
            },
            icon: Icon(Icons.remove, color: widget.iconColor?? AppColors.primaryLight,)
        ),
        const Spacer(),
        Transform.translate(
          offset:const  Offset(0, 2),
          child: SizedBox(
            width: 60,
            height: 30,
            child: TextField(
              //key:  const Key(AppKeys.counterTextField),
              controller: _quantityController,
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onTap: () => _quantityController.selection = TextSelection(baseOffset: 0, extentOffset: _quantityController.value.text.length),
              onChanged: (value){
                _quantity = double.tryParse(value)?? 1;
                widget.onChanged(_quantity);
              },
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '1',
                hintStyle: Theme.of(context).primaryTextTheme.bodyMedium!.copyWith(color: widget.textColor?? AppColors.textAccentLight),
              ),
              style: Theme.of(context).primaryTextTheme.bodyMedium,
            ),
          ),
        ),
        const Spacer(),
        IconButton(
            key: const Key('plusQuantity'),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onPressed: (){
              setState(() {
                _quantity++;
                _quantityController.text = _quantity.toString();
                widget.onChanged(_quantity);
              });
            },
            icon: Icon(Icons.add, color: widget.iconColor?? AppColors.primaryLight)),
      ],
    );
  }
}
