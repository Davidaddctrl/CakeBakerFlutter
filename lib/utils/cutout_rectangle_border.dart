import 'dart:math';

import 'package:material_ui/material_ui.dart';

// Thank you to Claude for writing this all.

class CutoutRectangleBorder extends OutlinedBorder {
  const CutoutRectangleBorder({
    required this.cutoutSize,
    required this.radius,
    super.side,
  });

  final Size cutoutSize;
  final double radius;

  Path _buildPath(Rect rect, {double inset = 0}) {
    final w = cutoutSize.width.clamp(0.0, max(0.0, rect.width));
    final h = cutoutSize.height.clamp(0.0, max(0.0, rect.height));

    final r = max(
      0.0,
      [radius, w / 2, h / 2, (rect.width - w) / 2, (rect.height - h) / 2]
          .reduce(min),
    );
    final corner = Radius.circular(max(0.0, r - inset));
    final concave = Radius.circular(max(0.0, r + inset));
    final outerR = corner.x;
    final innerR = concave.x;
    final box = rect.deflate(inset);

    final x = box.right - w;
    final y = box.bottom - h;

    return Path()
      ..moveTo(box.left + outerR, box.top)
      ..lineTo(box.right - outerR, box.top)
      ..arcToPoint(Offset(box.right, box.top + outerR), radius: corner)
      ..lineTo(box.right, y - outerR)
      ..arcToPoint(Offset(box.right - outerR, y), radius: corner)
      ..lineTo(x + innerR, y)
      ..arcToPoint(Offset(x, y + innerR), radius: concave, clockwise: false)
      ..lineTo(x, box.bottom - outerR)
      ..arcToPoint(Offset(x - outerR, box.bottom), radius: corner)
      ..lineTo(box.left + outerR, box.bottom)
      ..arcToPoint(Offset(box.left, box.bottom - outerR), radius: corner)
      ..lineTo(box.left, box.top + outerR)
      ..arcToPoint(Offset(box.left + outerR, box.top), radius: corner)
      ..close();
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      _buildPath(rect);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _buildPath(rect, inset: side.strokeInset);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;
    canvas.drawPath(
      _buildPath(rect, inset: -side.strokeOffset / 2),
      side.toPaint(),
    );
  }

  @override
  CutoutRectangleBorder copyWith({
    BorderSide? side,
    Size? cutoutSize,
    double? radius,
  }) {
    return CutoutRectangleBorder(
      side: side ?? this.side,
      cutoutSize: cutoutSize ?? this.cutoutSize,
      radius: radius ?? this.radius,
    );
  }

  @override
  ShapeBorder scale(double t) => CutoutRectangleBorder(
    side: side.scale(t),
    cutoutSize: cutoutSize * t,
    radius: radius * t,
  );

  @override
  bool operator ==(Object other) =>
      other is CutoutRectangleBorder &&
          other.side == side &&
          other.cutoutSize == cutoutSize &&
          other.radius == radius;

  @override
  int get hashCode => Object.hash(side, cutoutSize, radius);
}
