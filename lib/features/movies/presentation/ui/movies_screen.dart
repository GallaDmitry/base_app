import 'package:base_app/features/movies/presentation/ui/components/movies_grid.dart';
import 'package:base_app/features/movies/presentation/ui/components/movies_grid_skeleton.dart';
import 'package:base_app/shared_widgets/empty_state_widget.dart';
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
                          ? MoviesGrid(
                        key: const Key('movies_grid'),
                          movies: movies)
                          : Center(
                            child: EmptyStateWidget(
                              key: const Key('movies_empty_state'),
                              title: 'Nessun film trovato',
                              icon: 'assets/icons/smiley-sad.svg',
                              iconSize: 36,
                            )
                          ),
                    ),
                    loading: () => MoviesGridSkeleton(
                      key: const Key('movies_grid_skeleton'),
                    ),
                    error: (error, stack) =>
                        Center(
                            child: EmptyStateWidget(
                              key: const Key('movies_error_state'),
                              title: 'Si è verificato un errore',
                              text: 'Riprova più tardi.',
                              icon: 'assets/icons/warning-circle.svg',
                              iconSize: 36,
                              buttonText: 'Riprova',
                              onPressed: () {
                                ref.read(moviesControllerProvider.notifier).refresh();
                              },
                            )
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
