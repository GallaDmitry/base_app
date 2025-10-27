import 'dart:async';

import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as logger;

import '../utils/theme/colors.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/shared_widgets/app_text_field.dart';

class SearchField extends ConsumerStatefulWidget {
  final String hintText;
  final Function searchCallback;
  final String searchButtonLabel;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool showSearchButton;

  const SearchField({
    super.key,
    required this.hintText,
    required this.searchCallback,
    required this.searchButtonLabel,
    this.controller,
    this.focusNode,
    this.showSearchButton = false,
  });

  @override
  ConsumerState<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<SearchField>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _controller.addListener(() {
      ref.read(searchQueryProvider.notifier).setQuery(_controller.text);
      setState(() {});
    });

    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppTextField(
            key: const Key('search_text_field'),
            controller: _controller,
            focusNode: _focusNode,
            hint: widget.hintText,
            style: context.textTheme.bodySmall!,
            prefixIcon: Icon(Icons.search, color: AppColors.textAccentLight),
            suffixIcon: AnimatedOpacity(
              opacity: _controller.text.isNotEmpty ? 1 : 0,
              curve: Curves.easeInOut,
              duration: const Duration(milliseconds: 300),
              child: IconButton(
                onPressed: () => _controller.clear(),
                icon: Icon(
                  Icons.cancel,
                  color: AppColors.textAccentLight,
                ),
              ),
            ),
          ),
        ),
        SizeTransition(
          sizeFactor: !widget.showSearchButton
              ? _animationController
              : const AlwaysStoppedAnimation(1),
          axis: Axis.horizontal,
          child: FadeTransition(
            opacity: !widget.showSearchButton
                ? _animationController
                : const AlwaysStoppedAnimation(1),
            child: AppTextButton(
              text: widget.searchButtonLabel,
              onPressed: () => widget.searchCallback(),
            ),
          ),
        ),
      ],
    );
  }
}

class SearchQueryNotifier extends Notifier<String> {
  Timer? _debounceTimer;

  @override
  String build() {
    ref.onDispose(() {
      _debounceTimer?.cancel();
    });
    return '';
  }

  void setQuery(String query) {
    if (_debounceTimer != null) {
      logger.log('Canceling previous search', name: 'SearchQueryNotifier');
      _debounceTimer!.cancel();
    }
    _debounceTimer = Timer(const Duration(milliseconds: 200), () {
      logger.log('Searching for $query', name: 'SearchQueryNotifier');
      state = query;
    });
  }
}

final searchQueryProvider =
    NotifierProvider<SearchQueryNotifier, String>(SearchQueryNotifier.new);
