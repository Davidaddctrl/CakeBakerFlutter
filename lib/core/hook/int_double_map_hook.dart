import 'package:dart_mappable/dart_mappable.dart';

class IntDoubleMapHook extends MappingHook {
  const IntDoubleMapHook();

  @override
  Object? beforeEncode(Object? value) {
    if (value == null) return null;

    final map = value as Map<int, double>;

    return map.map(
          (key, value) => MapEntry(key.toString(), value),
    );
  }
}