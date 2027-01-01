import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';

class DecimalMapper extends SimpleMapper<Decimal> {
  const DecimalMapper();

  @override
  Decimal decode(dynamic value) {
    return Decimal.parse(value as String);
  }

  @override
  dynamic encode(Decimal self) {
    return self.toString();
  }
}

