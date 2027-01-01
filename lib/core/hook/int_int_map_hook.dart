import 'package:dart_mappable/dart_mappable.dart';

class IntIntMapHook extends MappingHook {
  const IntIntMapHook();

  @override
  Object? beforeEncode(Object? value) {
    final map = value as Map<int, int>;

    return map.map((key, value) => MapEntry(key.toString(), value));
  }
}
