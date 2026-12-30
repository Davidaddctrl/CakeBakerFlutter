import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

class NoIntrinsicHeight extends SingleChildRenderObjectWidget {
  const NoIntrinsicHeight({super.key, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderNoIntrinsicHeight();
}

class _RenderNoIntrinsicHeight extends RenderProxyBox {
  @override
  double computeMinIntrinsicHeight(double width) => 0;

  @override
  double computeMaxIntrinsicHeight(double width) => 0;
}
