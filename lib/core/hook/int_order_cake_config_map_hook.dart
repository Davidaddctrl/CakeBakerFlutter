import 'package:cake_baker/core/order/order_cake_settings.dart';
import 'package:dart_mappable/dart_mappable.dart';

class IntOrderCakeConfigMapHook extends MappingHook {
  const IntOrderCakeConfigMapHook();

  @override
  Object? beforeEncode(Object? value) {
    if (value == null) return null;

    final map = value as Map<int, OrderCakeConfig>;

    return map.map(
          (key, value) => MapEntry(
        key.toString(),
        value.toMap(),
      ),
    );
  }
}