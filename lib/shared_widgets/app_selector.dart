import 'package:flutter/material.dart';

const int _kHPadding = 0;

class Selector extends StatefulWidget {
  final int numberElement;
  final int selectedIndex;
  final List<String>? elementLabels;
  final Function(int)? callback;
  final double width;
  final double height;

  const Selector({
    super.key,
    required this.numberElement,
    this.selectedIndex = 0,
    this.elementLabels,
    this.callback,
    this.width = 100,
    this.height = 25,
  });

  @override
  State<Selector> createState() => _SelectorState();
}

class _SelectorState extends State<Selector> {
  int _intIndex = 0;

  @override
  void initState() {
    _intIndex = widget.selectedIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int numberElement = widget.numberElement;

    double sizeSelected = widget.elementLabels == null
        ? 30
        : (widget.width - _kHPadding - 6) / numberElement;
    double widthInt = widget.elementLabels == null
        ? numberElement * (sizeSelected + 6) + 6
        : (widget.width - _kHPadding);
    double heightInt =
        widget.elementLabels == null ? widthInt / 2.5 : widget.height;
    List<String> labels = widget.elementLabels == null
        ? List.generate(numberElement, (index) => "${index + 1}")
        : widget.elementLabels!;
    return Container(
      width: widthInt,
      height: heightInt,
      padding: const EdgeInsets.symmetric(horizontal: 3.0, vertical: 2.0),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(60.0)),
          color: Theme.of(context).colorScheme.secondaryContainer),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: sizeSelected,
              height: heightInt * 0.87,
              margin: EdgeInsets.only(
                  left: _intIndex * sizeSelected + 1 / numberElement,
                  right: 1 / numberElement),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(60),
                color:
                    MediaQuery.of(context).platformBrightness == Brightness.dark
                        ? const Color(0xff646469)
                        : const Color(0xffffffff),
              ),
            ),
          ),
          Row(
            children: List.generate(
              numberElement,
              (index) => InkWell(
                onTap: () {
                  if (_intIndex != index) {
                    setState(() {
                      _intIndex = index;
                    });
                    widget.callback?.call(index);
                  }
                },
                child: SizedBox(
                  width: sizeSelected,
                  child: Center(
                    child: Text(
                      labels[index],
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodyMedium!
                          .copyWith(
                            fontWeight: _intIndex == index
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
