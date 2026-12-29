import 'package:decimal/decimal.dart';

String formatEng(Decimal value) {
  const suffixes = [
    '',
    'K',
    'M',
    'B',
    'T',
    'Qa',
    'Qi',
    'Sx',
    'Sp',
    'Oc',
    'No',
  ];

  final thousand = Decimal.fromInt(1000);
  var divisor = Decimal.one;
  var tier = 0;

  while (tier < suffixes.length - 1 && value.abs() >= divisor * thousand) {
    divisor *= thousand;
    tier++;
  }

  final scaled = (value / divisor);

  final rounded = scaled.toDecimal(scaleOnInfinitePrecision: 1).round(scale: 1);

  return '$rounded${suffixes[tier]}';
}

String secondsToString(double totalSeconds) {
  final minutes = (totalSeconds / 60.0).floor();
  final seconds = (totalSeconds % 60.0).floor();
  if (minutes == 0) {
    return '$seconds seconds';
  } else {
    return '${minutes}m ${seconds}s';
  }
}