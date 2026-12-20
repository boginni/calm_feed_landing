import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_showcase_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_showcase_illustration_widget.dart';

class LandingShowcaseComponent extends StatelessWidget {
  const LandingShowcaseComponent({
    super.key,
    required this.showcase,
    required this.isIllustrationFirst,
    this.sideBySideMinWidth = 900,
  });

  final LandingShowcaseEntity showcase;
  final bool isIllustrationFirst;
  final double sideBySideMinWidth;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    final texts = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        Text(
          showcase.title,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          showcase.description,
          style: textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );

    if (context.width < sideBySideMinWidth) {
      return texts;
    }

    final illustration = LandingShowcaseIllustrationWidget(
      icon: showcase.icon,
    );

    final isIllustrationLast = !isIllustrationFirst;

    return Row(
      spacing: 64,
      children: [
        if (isIllustrationFirst) Expanded(flex: 2, child: illustration),
        Expanded(flex: 3, child: texts),
        if (isIllustrationLast) Expanded(flex: 2, child: illustration),
      ],
    );
  }
}
