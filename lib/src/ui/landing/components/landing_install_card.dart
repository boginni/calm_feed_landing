import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/browser_enum.dart';
import '../../../domain/dto/entities/install_entity.dart';
import '../../app/extensions/context_extensions.dart';

class LandingInstallCard extends StatelessWidget {
  const LandingInstallCard({
    super.key,
    required this.install,
    required this.onInstallPressed,
  });

  final InstallEntity install;
  final ValueChanged<String> onInstallPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final browser = install.browser;
    final url = install.url;

    final icon = switch (browser) {
      BrowserEnum.chrome => Icons.desktop_windows_outlined,
      BrowserEnum.firefox => Icons.devices_outlined,
    };

    final whereItRuns = switch (browser) {
      BrowserEnum.chrome => l10n.on_the_computer,
      BrowserEnum.firefox => l10n.on_the_computer_and_on_android,
    };

    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 16,
          children: [
            Icon(icon, size: 40, color: colorScheme.primary),
            Column(
              spacing: 4,
              children: [
                Text(browser.label, style: context.textTheme.titleLarge),
                Text(
                  whereItRuns,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            FilledButton(
              onPressed: url == null ? null : () => onInstallPressed(url),
              child: Text(
                url == null ? l10n.coming_soon : l10n.add_to_x(browser.label),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
