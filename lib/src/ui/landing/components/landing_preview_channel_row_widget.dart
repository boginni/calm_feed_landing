import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class LandingPreviewChannelRowWidget extends StatelessWidget {
  const LandingPreviewChannelRowWidget({
    super.key,
    this.title,
    required this.channel,
  });

  /// Null when the card hides the title, as on Medium for a channel you don't
  /// follow.
  final String? title;
  final String channel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final title = this.title;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: colorScheme.surfaceContainerHighest,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              if (title != null)
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall,
                ),
              Text(
                channel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
