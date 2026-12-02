import "package:cashier/http/async/async_state.dart";
import 'package:flutter/foundation.dart';

class RequestObservable<T> extends ValueNotifier<AsyncState<T>> {
  final Future<T> Function() _action;
  bool _disposed = false;

  RequestObservable(this._action) : super(AsyncIdle<T>());

  Future<void> execute() async {
    value = AsyncLoading<T>();
    try {
      final result = await _action();
      if (!_disposed) value = AsyncSuccess<T>(result);
    } catch (e) {
      if (!_disposed) value = AsyncError<T>(e);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
