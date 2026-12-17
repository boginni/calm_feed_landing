import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_icon_enum.dart';

class LandingIconWidget extends StatelessWidget {
  const LandingIconWidget({
    super.key,
    required this.icon,
    required this.size,
    required this.color,
  });

  final LandingIconEnum icon;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final iconData = switch (icon) {
      LandingIconEnum.layers => Icons.layers_outlined,
      LandingIconEnum.levels => Icons.tune,
      LandingIconEnum.focus => Icons.headphones_outlined,
      LandingIconEnum.phone => Icons.smartphone_outlined,
      LandingIconEnum.privacy => Icons.lock_outline,
      LandingIconEnum.youtube => Icons.smart_display_outlined,
      LandingIconEnum.x => Icons.forum_outlined,
      LandingIconEnum.instagram => Icons.photo_camera_outlined,
      LandingIconEnum.shorts => Icons.block,
      LandingIconEnum.rageBait => Icons.local_fire_department_outlined,
      LandingIconEnum.corrections => Icons.check_circle_outline,
      LandingIconEnum.memory => Icons.history,
      LandingIconEnum.keywords => Icons.text_fields,
      LandingIconEnum.other => Icons.eco_outlined,
    };

    return Icon(iconData, size: size, color: color);
  }
}
