import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';

class IntDecimalMapHook extends MappingHook {
  const IntDecimalMapHook();

  @override
  Object? beforeEncode(Object? value) {
    final map = value as Map<int, Decimal>;

    return map.map(
          (key, value) => MapEntry(
        key.toString(),
        value.toString(),
      ),
    );
  }

  @override
  Object? afterDecode(Object? value) {
    final map = value as Map<String, dynamic>;

    return map.map(
          (key, value) => MapEntry(
        int.parse(key),
        Decimal.parse(value as String),
      ),
    );
  }
}
