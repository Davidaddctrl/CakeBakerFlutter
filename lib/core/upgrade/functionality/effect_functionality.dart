part of 'upgrade_functionality.dart';

sealed class EffectFunctionality<T extends EffectFunctionality<T>>
    extends UpgradeFunctionality<T> {
  const EffectFunctionality();
}