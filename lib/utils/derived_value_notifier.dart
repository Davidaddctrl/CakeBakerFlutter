import 'package:flutter/foundation.dart';

class DerivedValueNotifier<T, R> extends ValueNotifier<R> {
  final ValueNotifier<T> source;
  final R Function(T) selector;
  final bool Function(R, R) equals;

  DerivedValueNotifier(
      this.source,
      this.selector, {
        bool Function(R, R)? equals,
      })  : equals = equals ?? _defaultEquals<R>,
        super(selector(source.value)) {
    source.addListener(_update);
  }

  static bool _defaultEquals<R>(R a, R b) {
    if (a is List && b is List) {
      return listEquals(a, b);
    }
    return a == b;
  }

  void _update() {
    final next = selector(source.value);

    if (!equals(value, next)) {
      value = next;
    }
  }

  @override
  void dispose() {
    source.removeListener(_update);
    super.dispose();
  }
}