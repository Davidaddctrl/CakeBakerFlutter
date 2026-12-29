import 'package:material_ui/material_ui.dart';

class CombinedValueNotifier<A, B> extends ValueNotifier<(A, B)> {
  final ValueNotifier<A> first;
  final ValueNotifier<B> second;

  CombinedValueNotifier(this.first, this.second)
      : super((first.value, second.value)) {
    first.addListener(_update);
    second.addListener(_update);
  }

  void _update() {
    value = (first.value, second.value);
  }

  @override
  void dispose() {
    first.removeListener(_update);
    second.removeListener(_update);
    super.dispose();
  }
}
