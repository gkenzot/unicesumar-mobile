import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:movies/ui/theme/theme.dart';

typedef OnSearch = void Function(String searchString);

class GenreSearchRow extends ConsumerStatefulWidget {
  final OnSearch onSearch;
  final String initialSearch;

  const GenreSearchRow({
    required this.onSearch,
    this.initialSearch = '',
    super.key,
  });

  @override
  ConsumerState<GenreSearchRow> createState() => _GenreSearchRowState();
}

class _GenreSearchRowState extends ConsumerState<GenreSearchRow> {
  late TextEditingController movieTextController;
  final FocusNode textFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    movieTextController = TextEditingController(text: widget.initialSearch);
  }

  @override
  void didUpdateWidget(covariant GenreSearchRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSearch != widget.initialSearch &&
        movieTextController.text != widget.initialSearch) {
      movieTextController.text = widget.initialSearch;
    }
  }

  @override
  void dispose() {
    movieTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child: TextField(
              style: TextStyle(color: themedIconColor(context)),
              focusNode: textFocusNode,
              keyboardType: TextInputType.text,
              enableSuggestions: false,
              autofocus: false,
              onSubmitted: (value) {
                widget.onSearch(value);
              },
              controller: movieTextController,
              autocorrect: false,
              decoration: InputDecoration(
                filled: true,
                focusColor: themedSearchBarBackground(context),
                focusedBorder: null,
                enabledBorder: null,
                fillColor: themedSearchBarBackground(context),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                hintText: 'movie name, genre',
                hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: themedMutedColor(context),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    movieTextController.clear();
                    widget.onSearch('');
                  },
                  icon: Icon(Icons.close, color: themedIconColor(context)),
                ),
                prefixIcon: IconButton(
                  icon: Icon(Icons.search, color: themedIconColor(context)),
                  onPressed: () {
                    widget.onSearch(movieTextController.text);
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
