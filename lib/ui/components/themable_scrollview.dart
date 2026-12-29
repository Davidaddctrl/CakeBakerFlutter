import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

class ThemableScrollView extends StatefulWidget {
  final Axis scrollDirection;
  final double sideSpace;
  final Widget child;

  const ThemableScrollView({
    super.key,
    required this.scrollDirection,
    required this.sideSpace,
    required this.child,
  });

  @override
  State<ThemableScrollView> createState() => _ThemableScrollViewState();
}

class _ThemableScrollViewState extends State<ThemableScrollView> {
  late final ScrollController _scrollController;
  bool _hasOverflow = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final fullSideSpace = _hasOverflow ? (24.0 + widget.sideSpace) : 0.0;
    final bottomPadding = widget.scrollDirection == Axis.horizontal ? fullSideSpace : 0.0;
    final rightPadding = widget.scrollDirection == Axis.vertical ? fullSideSpace : 0.0;
    return ScrollbarTheme(
      data: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(theme.scrollbarTheme.thumbColor ),
        trackColor: WidgetStateProperty.all(Colors.transparent),
        trackBorderColor: WidgetStateProperty.all(Colors.transparent),
        thickness: WidgetStateProperty.all(24.0),
        radius: const Radius.circular(8),
      ),
      child: Listener(
        onPointerSignal: (event) {
          if (event is PointerScrollEvent && widget.scrollDirection == Axis.horizontal) {
            _scrollController.jumpTo(
              (_scrollController.offset + event.scrollDelta.dy).clamp(
                0.0,
                _scrollController.position.maxScrollExtent,
              ),
            );
          }
        },
        child: Scrollbar(
          controller: _scrollController,
          thumbVisibility: true,
          trackVisibility: true,
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: (notification) {
              final hasOverflow = notification.metrics.maxScrollExtent > 0;
              if (notification.depth == 0 && hasOverflow != _hasOverflow) {
                setState(() => _hasOverflow = hasOverflow);
              }
              return false;
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: widget.scrollDirection,
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomPadding, right: rightPadding),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
