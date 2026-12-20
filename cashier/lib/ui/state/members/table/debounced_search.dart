import "package:flutter/material.dart";

import "dart:async";

import 'package:cashier/http/controller/gym_member_controller.dart';
import 'package:cashier/http/async/async_state.dart';

class DebouncedSearch extends StatefulWidget {
  final ValueChanged<String> onDebouncedChanged;

  const DebouncedSearch({super.key, required this.onDebouncedChanged});

  @override
  State<StatefulWidget> createState() => _DebouncedSearchState();
}

class _DebouncedSearchState extends State<DebouncedSearch> {
  static const double _INPUT_SIZED_BOX_HEIGHT = 60;
  Timer? _debounce;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      height: _INPUT_SIZED_BOX_HEIGHT,
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search),
          hintText: 'Search',
          border: ShapedInputBorder(shape: ContinuousRectangleBorder()),
        ),
        onChanged: (String value) {
          _debounce?.cancel();
          _debounce = Timer(
            const Duration(milliseconds: 500),
            () => widget.onDebouncedChanged(value),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
