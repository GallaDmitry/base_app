import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/theme/colors.dart';
import 'package:base_app/shared_widgets/app_icon.dart';

/// A custom sub-screen widget that provides a consistent layout for pages with a header and content area.
///
/// The [SubScreen] widget is designed to serve as a base layout for secondary pages within the app. It includes an optional back button, a page title, and areas for extra widgets and a floating action button.
///
/// [child] is the main content of the screen, typically a widget or layout.
/// [pageTitle] is the optional title displayed at the top of the screen.
/// [backButtonLabel] is the optional label for the back button.
/// [extraWidget] is an optional widget that appears next to the page title.
/// [extraWidget2] is an optional widget that appears in the top right corner, next to the back button.
/// [floatingButton] is an optional floating action button displayed on the screen.
/// [padding] is the optional padding around the main content.
/// [disablePopBack] is an optional flag to disable the back navigation action.
/// [extraPopCallback] is an optional callback function that gets triggered before the back navigation action.
///
/// Example usage:
/// ```dart
/// SubScreen(
///   pageTitle: 'Settings',
///   backButtonLabel: 'Back',
///   child: SettingsForm(),
///   floatingButton: FloatingActionButton(
///     onPressed: () {},
///     child: Icon(Icons.save),
///   ),
/// )
/// ```wha
class SubScreen extends StatelessWidget {
  final Widget child;
  final String? pageTitle;
  final String? backButtonLabel;
  final Widget? extraWidget;
  final Widget? extraWidget2;
  final Widget? floatingButton;
  final double? padding;
  final bool? disablePopBack;
  final Function? extraPopCallback;

  const SubScreen({
    super.key,
    required this.child,
    this.pageTitle,
    this.disablePopBack,
    this.backButtonLabel,
    this.padding,
    this.extraWidget,
    this.extraWidget2,
    this.floatingButton,
    this.extraPopCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: floatingButton,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Visibility(
                visible: backButtonLabel != null,
                child: Padding(
                  padding: const EdgeInsets.only(top: Sizes.p4),
                  child: Row(
                    children: [
                      TextButton.icon(
                        key: const Key('backButton'),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.all(kAppHPadding),
                          visualDensity: VisualDensity.compact,
                        ),
                        icon: AppIcon(
                          iconName: IconNames.arrowLeft,
                          size: Sizes.p16,
                          color: context.colors.primary,
                        ),
                        onPressed: () {
                          if (extraPopCallback != null) {
                            extraPopCallback!();
                          }
                          if (disablePopBack == true) {
                            return;
                          }
                          Navigator.pop(context);
                        },
                        label: Text(
                          backButtonLabel ?? '',
                          style: context.textTheme.bodyMedium!
                              .copyWith(color: context.colors.primary),
                        ),
                      ),
                      const Spacer(),
                      Visibility(
                        visible: extraWidget2 != null,
                        child: extraWidget2 ?? const Text(''),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kAppHPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Visibility(
                                visible: pageTitle != null,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          pageTitle ?? "",
                                          maxLines: 2,
                                          style: context.textTheme
                                              .headlineMedium,
                                        ),
                                        const SizedBox(height: Sizes.p16),
                                      ],
                                    ),
                                    Visibility(
                                      visible: extraWidget != null,
                                      child: extraWidget ?? const Text(''),
                                    )
                                  ],
                                ),
                              ),
                              child
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SubScreen2 extends StatelessWidget {
  final Widget child;
  final Widget? childFill;
  final Widget? fixedWidget;
  final String? pageTitle;
  final String? backButtonLabel;
  final Widget? extraWidget;
  final dynamic backRouteArgument;
  final Function? extraPopCallback;
  final ScrollController? scrollController;

  const SubScreen2({
    super.key,
    required this.child,
    this.fixedWidget,
    this.childFill,
    this.pageTitle,
    this.backButtonLabel,
    this.backRouteArgument,
    this.scrollController,
    this.extraWidget,
    this.extraPopCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Breakpoint.tablet,
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kAppHPadding,
                  ),
                  child: CustomScrollView(
                    shrinkWrap: true,
                    controller: scrollController,
                    slivers: [
                      SliverSafeArea(
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Visibility(
                                visible: backButtonLabel != null,
                                child: TextButton.icon(
                                  onPressed: () {
                                    if (extraPopCallback != null) {
                                      extraPopCallback!();
                                    }
                                    Navigator.pop(context, backRouteArgument);
                                  },
                                  icon: AppIcon(
                                    iconName: IconNames.arrowLeft,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                  label: Text(
                                    backButtonLabel ?? '',
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .bodyMedium!
                                        .copyWith(
                                          color: AppColors.primaryDark,
                                        ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: backButtonLabel == null,
                                child: const SizedBox(height: Sizes.p16),
                              ),
                              Visibility(
                                visible: pageTitle != null,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          pageTitle ?? "",
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .headlineMedium,
                                        ),
                                        const SizedBox(height: Sizes.p16),
                                      ],
                                    ),
                                    Visibility(
                                      visible: extraWidget != null,
                                      child: extraWidget ?? const Text(''),
                                    )
                                  ],
                                ),
                              ),
                              child
                            ],
                          ),
                        ),
                      ),
                      if (childFill != null)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          fillOverscroll: true,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Expanded(child: childFill ?? const Text('')),
                              const SizedBox(height: Sizes.p12)
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                if (fixedWidget != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: Sizes.p12),
                      width: double.infinity,
                      color: Theme.of(context).colorScheme.surface,
                      child: fixedWidget,
                    ),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
