import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'in_app_review.g.dart';

@Riverpod(keepAlive: true)
InAppReview inAppReview(Ref ref) {
  return InAppReview.instance;
}

/// Helper class used to show the in-app rating prompt when a certain number of
/// tasks has been completed
class InAppRatingService {
  const InAppRatingService(this.ref);
  final Ref ref;

  // * Used to show the prompt
  InAppReview get _inAppReview => ref.read(inAppReviewProvider);

  /// Requests a review if certain conditions are met
  Future<void> requestReviewIfNeeded({required int completedTasksCount}) async {
    // * Don't show rating prompt on web (not supported)
    if (kIsWeb) {
      return;
    }

    // TODO: Decide when to show the rating prompt
    if (await _inAppReview.isAvailable()) {
      await _inAppReview.requestReview();
    }
  }
}

@riverpod
InAppRatingService inAppRatingService(InAppRatingServiceRef ref) {
  return InAppRatingService(ref);
}