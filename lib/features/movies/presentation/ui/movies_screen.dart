import 'package:base_app/features/movies/presentation/ui/components/movies_grid.dart';
import 'package:base_app/features/movies/presentation/ui/components/movies_grid_skeleton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared_widgets/app_text.dart';
import '../../../../shared_widgets/async_error_widget.dart';
import '../../../../shared_widgets/search_field.dart';
import '../../../../utils/constants.dart';
import '../controller/movies_controller.dart';

class MoviesScreen extends ConsumerWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesState = ref.watch(moviesControllerProvider);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kAppHPadding)
                .copyWith(top: MediaQuery.of(context).padding.top),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextHl('Film di tendenza'),
                gapH4,
                SearchField(
                  hintText: 'Cerca...',
                  searchButtonLabel: 'Cancel',
                  searchCallback: () {},
                ),
                Expanded(
                  child: moviesState.when(
                    data: (movies) => RefreshIndicator(
                      onRefresh: () => ref.read(moviesControllerProvider.notifier).refresh(),
                      child: movies.isNotEmpty
                          ? MoviesGrid(movies: movies)
                          : Center(
                            child: Container(
                                child: AppTextBl('Nessun film trovato'),
                              ),
                          ),
                    ),
                    loading: () => MoviesGridSkeleton(),
                    error: (error, stack) => Center(
                      child: AsyncErrorWidget(
                        error: '$error',
                        onRetry: () {
                          ref.read(moviesControllerProvider.notifier).refresh();
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
