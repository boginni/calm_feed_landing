import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import 'landing_preview_channel_row_widget.dart';

class LandingPreviewVideoTile extends StatelessWidget {
  const LandingPreviewVideoTile({
    super.key,
    required this.title,
    required this.channel,
    required this.thumbnailColors,
  });

  final String title;
  final String channel;
  final List<Color> thumbnailColors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: thumbnailColors,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.play_arrow_rounded,
                size: 40,
                color: context.colorScheme.onPrimaryContainer.withValues(
                  alpha: 0.4,
                ),
              ),
            ),
          ),
        ),
        LandingPreviewChannelRowWidget(title: title, channel: channel),
      ],
    );
  }
}
