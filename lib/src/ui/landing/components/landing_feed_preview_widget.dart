import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import 'landing_grid_widget.dart';
import 'landing_preview_filtered_tile.dart';
import 'landing_preview_video_tile.dart';

/// A drawing of a feed where [LandingPreviewFilteredTile] covers two videos.
class LandingFeedPreviewWidget extends StatelessWidget {
  const LandingFeedPreviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;

    return ExcludeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: LandingGridWidget(
            minColumnWidth: 140,
            spacing: 20,
            children: [
              LandingPreviewVideoTile(
                title: l10n.lo_fi_beats_to_study_to,
                channel: l10n.calm_beats,
                thumbnailColors: [
                  colorScheme.primaryContainer,
                  colorScheme.tertiaryContainer,
                ],
              ),
              LandingPreviewFilteredTile(channel: l10n.a_news_channel),
              LandingPreviewVideoTile(
                title: l10n.ant_wars_in_my_garden,
                channel: l10n.backyard_nature,
                thumbnailColors: [
                  colorScheme.tertiaryContainer,
                  colorScheme.secondaryContainer,
                ],
              ),
              LandingPreviewVideoTile(
                title: l10n.easy_sourdough_at_home,
                channel: l10n.home_kitchen,
                thumbnailColors: [
                  colorScheme.secondaryContainer,
                  colorScheme.primaryContainer,
                ],
              ),
              LandingPreviewFilteredTile(channel: l10n.a_politics_channel),
              LandingPreviewVideoTile(
                title: l10n.live_piano_session,
                channel: l10n.keys_and_coffee,
                thumbnailColors: [
                  colorScheme.primaryContainer,
                  colorScheme.secondaryContainer,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
