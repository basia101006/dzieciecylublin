import 'package:flutter/material.dart';

import 'timeline_milestone.dart';

class TimelineWidget extends StatelessWidget {
  final List<String> labels;
  final List<String> descriptions;
  final List<IconData> icons;
  final List<bool> isActives;
  final VoidCallback? onTap;

  const TimelineWidget({
    required this.labels,
    required this.descriptions,
    required this.icons,
    required this.isActives,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(labels.length, (index) {
        return TimelineMilestoneWidget(
          label: labels[index],
          description: descriptions[index],
          icon: icons[index],
          isActive: isActives[index],
        );
      }),
    );
  }
}