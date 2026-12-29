import 'dart:math';

double mapDouble(
    double n,
    double inMin,
    double inMax,
    double outMin,
    double outMax,
    ) {
  return (n - inMin) * (outMax - outMin) / (inMax - inMin) + outMin;
}

double mapDoubleBiased(
    double n,
    double inMin,
    double inMax,
    double outMin,
    double outMax,
    double bias,
    ) {
  final adjustedBias = -bias;
  final normalized = (n - inMin) / (inMax - inMin);

  final biased = pow(
    normalized,
    adjustedBias >= 0.0 ? (adjustedBias + 1.0) : (1.0 - adjustedBias),
  ).toDouble();

  return adjustedBias >= 0
      ? outMin + biased * (outMax - outMin)
      : outMax - biased * (outMax - outMin);
}

double weightedRandom(double weight, double max, Random random) {
  final n = random.nextDouble();
  final weighted = pow(n, 1.0 / weight).toDouble();

  return weighted * max;
}

int weightedRandomInt(double weight, int max, Random random) {
  return min(
    weightedRandom(weight, max.toDouble(), random).floor(),
    max - 1,
  );
}

T? weightedRandomItem<T>(double weight, List<T> items, Random random) {
  final index = weightedRandomInt(weight, items.length, random);
  if (index < 0 || index >= items.length) {
    return null;
  }
  return items[index];
}