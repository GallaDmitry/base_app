import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MenuWrapper extends ConsumerWidget {
  final Widget child;
  final List<PopupMenuEntry<dynamic>> buildMenuItems;

  const MenuWrapper({
    super.key,
    required this.child,
    required this.buildMenuItems,
  });

  getPosition(BuildContext context) {
    final RenderBox? overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;

    final RenderBox? widgetRenderBox = context.findRenderObject() as RenderBox?;

    final Offset? offset =
        widgetRenderBox?.localToGlobal(Offset.zero, ancestor: overlay);

    return offset != null
        ? RelativeRect.fromLTRB(
            offset.dx,
            offset.dy + (widgetRenderBox?.size.height ?? 0),
            (overlay?.size.width ?? 0) -
                offset.dx -
                (widgetRenderBox?.size.width ?? 0) / 2,
            overlay?.size.height ?? 0,
          )
        : null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Builder(
      builder: (context) {
        return InkWell(
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          onTap: () => showMenu(
            context: context,
            elevation: 10,
            color: context.colors.primaryContainer,
            position: getPosition(context) ?? RelativeRect.fromLTRB(0, 0, 0, 0),
            shadowColor: Colors.black.withAlpha(150),
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            items: buildMenuItems,
          ),
          child: child,
        );
      },
    );
  }
}
