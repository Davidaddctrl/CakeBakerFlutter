import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';

class IntIntDecimalMapHook extends MappingHook {
  const IntIntDecimalMapHook();

  @override
  Object? beforeEncode(Object? value) {
    if (value == null) return null;

    final map = value as Map<int, Map<int, Decimal>>;

    return map.map(
          (key, value) => MapEntry(
        key.toString(),
        value.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
        ),
      ),
    );
  }
}