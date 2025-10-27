import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_app/utils/helpers/show_app_dialog.dart';

import '../api/interceptors/loading_state_interceptor.dart';

/// A custom widget that provides a guard mechanism to handle loading, error, and success states in the UI.
///
/// The [GuardWidget] listens to the state of the [loadingControllerProvider] and responds accordingly
/// by showing a loading dialog, dismissing the dialog, or displaying an error message. It ensures that
/// the child widget is only displayed when the loading or error state is properly handled.
///
/// [child] is the widget to be displayed once the loading or error state is resolved.
///
/// Example usage:
/// ```dart
/// GuardWidget(
///   child: MyContentWidget(),
/// )
/// ```
class GuardWidget extends ConsumerWidget {
  final Widget child;
  final bool active;

  const GuardWidget({
    super.key,
    required this.child,
    this.active = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ProgressHUD(
      barrierColor: Colors.black54,
      backgroundColor: Colors.transparent,
      borderColor: Colors.transparent,
      textStyle: context.textTheme.bodyLarge!.copyWith(
        color: Colors.white,
      ),
      child: Consumer(
        builder: (context, ref, _) {
          ref.listen(
            loadingControllerProvider,
            (_, next) {
              if (active) {
                const keepLoading = false;
                final progress = ProgressHUD.of(context);

                if (next is AsyncLoading &&
                    (ModalRoute.of(context)?.isCurrent ?? false)) {
                  progress!.showWithText('Attendi...');
                } else if (next is AsyncError &&
                    (ModalRoute.of(context)?.isCurrent ?? false)) {
                  progress!.dismiss();
                  showErrorDialog(
                    context,
                    error: next.error.toString(),
                  );
                } else if (next is AsyncData && !keepLoading) {
                  progress!.dismiss();
                }
              }
            },
          );
          return child;
        },
      ),
    );
  }
}
