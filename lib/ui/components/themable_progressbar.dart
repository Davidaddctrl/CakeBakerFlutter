import 'package:cake_baker/ui/theme/app_progressbar_theme.dart';
import 'package:material_ui/material_ui.dart';

class ThemableProgressbar extends StatelessWidget {
  final AppProgressbarTheme progressbarTheme;
  final String label;
  final double progress;
  final Duration progressAnimationDuration;
  final bool running;

  const ThemableProgressbar({
    super.key,
    required this.progress,
    required this.label,
    required this.progressbarTheme,
    required this.progressAnimationDuration,
    required this.running,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: progress.clamp(0.0, 1.0)),
      duration: progressAnimationDuration,
      curve: Curves.linear,
      builder: (context, value, child) {
        return Material(
          color: Colors.transparent,
          shape: progressbarTheme.shape,
          clipBehavior: Clip.antiAlias,
          child: Stack(
            alignment: AlignmentGeometry.center,
            children: [
              LinearProgressIndicator(
                value: running ? value : 0,
                minHeight: progressbarTheme.minHeight,
                backgroundColor: progressbarTheme.backgroundColor,
                color: progressbarTheme.fillColor,
                borderRadius: progressbarTheme.shape.borderRadius,
                stopIndicatorRadius: 0,
                trackGap: 0,
              ),
              if (running)
                Text(label, style: progressbarTheme.textStyle,)
            ],
          ),
        );
      },
    );
  }
}
