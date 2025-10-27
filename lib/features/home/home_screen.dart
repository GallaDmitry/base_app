import 'package:base_app/shared_widgets/app_button.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/in_app_review.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../utils/constants.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kAppHPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextHm('Home Screen'),
              AppButton(
                label: 'Test inAppReview',
                onPressed: () => ref
                    .read(inAppRatingServiceProvider)
                    .requestReviewIfNeeded(completedTasksCount: 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
