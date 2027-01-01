import 'package:dart_mappable/dart_mappable.dart';
part 'random_config.mapper.dart';

@MappableClass()
class RandomConfig with RandomConfigMappable {
  final double minWeight;
  final double maxWeight;
  final double weightBias;
  
  const RandomConfig({
    required this.minWeight,
    required this.maxWeight,
    required this.weightBias,
  });
}
