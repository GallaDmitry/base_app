import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AppPageView extends StatefulWidget {
  final List<Widget> children;

  const AppPageView({super.key, required this.children});

  @override
  State<AppPageView> createState() => _AppPageViewState();
}

class _AppPageViewState extends State<AppPageView> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > Breakpoint.tablet;
    return LayoutBuilder(builder: (context, constraints) {
      return SizedBox(
        height: isTablet ? constraints.maxWidth * .5 : constraints.maxWidth + 60,
        width: constraints.maxWidth,
        child: Column(
          children: [
            Expanded(
              child: !isTablet
                  ? PageView(
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      children: widget.children,
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: List.generate(
                        widget.children.length,
                        (index) => Expanded(
                          child: widget.children[index],
                        ),
                      ),
                    ),
            ),
            Visibility(
              visible: !isTablet,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ScrollIndicator(
                  totalElements: widget.children.length,
                  selectedPage: _currentPage,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class ScrollIndicator extends StatelessWidget {
  final int totalElements;
  final int selectedPage;

  const ScrollIndicator(
      {super.key, required this.totalElements, required this.selectedPage});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalElements,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: selectedPage == index
                  ? Theme.of(context).colorScheme.onSurface
                  : Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withOpacity(0.25),
              borderRadius: BorderRadius.circular(50),
            ),
          ),
        ),
      ),
    );
  }
}
