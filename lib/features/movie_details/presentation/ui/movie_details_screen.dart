import 'package:base_app/features/movie_details/presentation/ui/components/movie_details_content.dart';
import 'package:base_app/shared_widgets/empty_state_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controller/movie_details_controller.dart';
class MovieDetailsScreen extends ConsumerWidget {
  final int id;

  const MovieDetailsScreen({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieDetailsState = ref.watch(movieDetailsControllerProvider(id));
    return Scaffold(
      key: Key('movie_details_screen_$id'),
      body: movieDetailsState.when(
          data: (movieDetails) => MovieDetailsContent(
                movieDetails: movieDetails,
          ),
          error: (e, st) => Center(
                child: EmptyStateWidget(
                    title: 'Si è verificato un errore durante il caricamento dei dettagli del film',
                    text: 'Riprova più tardi.',
                    icon: 'assets/icons/warning-circle.svg',
                    iconSize: 36,
                    buttonText: 'Riprova',
                    onPressed: () {
                      ref.read(movieDetailsControllerProvider(id).notifier).getMovieDetails(id);
                    }),
              ),
          loading: () => const Center(
                child: CupertinoActivityIndicator(),
              )),
    );
  }
}
