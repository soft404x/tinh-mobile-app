import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

enum TrackState { done, current, upcoming }

class TimelineStep {
  const TimelineStep({
    required this.title,
    required this.subtitle,
    required this.state,
  });
  final String title;
  final String subtitle;
  final TrackState state;
}

/// Order tracking steps with a connecting line.
class StatusTimeline extends StatelessWidget {
  const StatusTimeline({super.key, required this.steps});

  final List<TimelineStep> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          _row(context, steps[i], i == steps.length - 1),
      ],
    );
  }

  Widget _row(BuildContext context, TimelineStep s, bool last) {
    final done = s.state == TrackState.done;
    final current = s.state == TrackState.current;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done
                        ? context.colors.primary
                        : context.colors.surface,
                    border: done
                        ? null
                        : Border.all(
                            color: current
                                ? context.colors.primary
                                : context.colors.border,
                            width: current ? 6 : 2,
                          ),
                  ),
                  alignment: Alignment.center,
                  child: done
                      ? AppIcon(
                          AppIcons.check,
                          size: 16,
                          color: context.colors.onPrimary,
                        )
                      : null,
                ),
                if (!last)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      color: done
                          ? context.colors.primary
                          : context.colors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 3, bottom: last ? 0 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.title,
                    style: context.text.itemTitle.copyWith(
                      color: done || current
                          ? context.colors.text
                          : context.colors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(s.subtitle, style: context.text.caption),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
