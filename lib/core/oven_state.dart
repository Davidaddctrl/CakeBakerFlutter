import 'package:dart_mappable/dart_mappable.dart';
part "oven_state.mapper.dart";

@MappableClass(
  generateMethods: GenerateMethods.all & ~GenerateMethods.copy,
)
class OvenState {
  final int selectedCake;
  final int? currentlyBakingCake;
  final double ovenProgress;

  const OvenState({
    required this.selectedCake,
    this.currentlyBakingCake,
    required this.ovenProgress,
  });

  static const _undefined = Object();

  OvenState copyWith({
    int? selectedCake,
    Object? currentlyBakingCake = _undefined,
    double? ovenProgress,
  }) {
    return OvenState(
      selectedCake: selectedCake ?? this.selectedCake,
      currentlyBakingCake:  identical(currentlyBakingCake, _undefined)
          ? this.currentlyBakingCake
          : currentlyBakingCake as int?,
      ovenProgress: ovenProgress ?? this.ovenProgress,
    );
  }
}
