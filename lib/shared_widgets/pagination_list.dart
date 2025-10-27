import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';


class PaginationList<T> extends ConsumerWidget {
  final int pageSize;
  final Widget Function(T item) generalWidget;
  final FutureProvider<List<T>> Function(int page) dataProvider;

  const PaginationList({
    super.key,
    this.pageSize = 20,
    required this.generalWidget,
    required this.dataProvider,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      itemBuilder: (context, index) {
        final page = index ~/ pageSize + 1;
        final indexInPage = index % pageSize;

        final AsyncValue<List<T>> responseAsync = ref.watch(dataProvider(page));

        return responseAsync.when(
          error: (err, stack) {
            return Text(err.toString());
          },
          loading: () => Shimmer.fromColors(
            baseColor: context.colors.primaryContainer,
            highlightColor: context.colors.surface,
            direction: ShimmerDirection.ltr,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          data: (items) {
            if (indexInPage >= items.length) {
              return null;
            }
            final item = items[indexInPage];
            return Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: generalWidget(item),
              ),
            );
          },
        );
      },
    );
  }
}
