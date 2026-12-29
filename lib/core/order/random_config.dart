class RandomConfig {
  final double minWeight;
  final double maxWeight;
  final double weightBias;
  
  const RandomConfig({
    required this.minWeight,
    required this.maxWeight,
    required this.weightBias,
  });
  
  RandomConfig copyWith({
    double? minWeight,
    double? maxWeight,
    double? weightBias,
  }) {
    return RandomConfig(
      minWeight: minWeight ?? this.minWeight,
      maxWeight: maxWeight ?? this.maxWeight,
      weightBias: weightBias ?? this.weightBias,
    );
  }  
}
