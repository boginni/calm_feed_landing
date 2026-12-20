import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import 'landing_preview_button_widget.dart';
import 'landing_preview_channel_row_widget.dart';

/// A copy of the extension's card over a filtered video, with
/// [LandingPreviewButtonWidget]s.
class LandingPreviewFilteredTile extends StatelessWidget {
  const LandingPreviewFilteredTile({super.key, required this.channel});

  final String channel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  spacing: 12,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 6,
                      children: [
                        Icon(Icons.eco, size: 18, color: colorScheme.primary),
                        Text(
                          l10n.potentially_alarming,
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        LandingPreviewButtonWidget(
                          label: l10n.not_alarming,
                          isPrimary: false,
                        ),
                        LandingPreviewButtonWidget(
                          label: l10n.show,
                          isPrimary: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        LandingPreviewChannelRowWidget(channel: channel),
      ],
    );
  }
}
