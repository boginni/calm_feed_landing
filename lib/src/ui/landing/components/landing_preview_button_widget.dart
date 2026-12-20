import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class LandingPreviewButtonWidget extends StatelessWidget {
  const LandingPreviewButtonWidget({
    super.key,
    required this.label,
    required this.isPrimary,
  });

  final String label;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: isPrimary ? colorScheme.primary : colorScheme.surface,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Text(
          label,
          style: context.textTheme.labelMedium?.copyWith(
            color: isPrimary ? colorScheme.onPrimary : colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
