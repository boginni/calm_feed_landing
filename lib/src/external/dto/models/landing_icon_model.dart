import '../../../domain/dto/entities/landing_icon_enum.dart';

class LandingIconModel {
  const LandingIconModel(this.name);

  final Object? name;

  /// An icon this version of the page doesn't know is [LandingIconEnum.other].
  LandingIconEnum toEntity() {
    return switch (name) {
      'layers' => LandingIconEnum.layers,
      'levels' => LandingIconEnum.levels,
      'focus' => LandingIconEnum.focus,
      'phone' => LandingIconEnum.phone,
      'privacy' => LandingIconEnum.privacy,
      'youtube' => LandingIconEnum.youtube,
      'x' => LandingIconEnum.x,
      'instagram' => LandingIconEnum.instagram,
      'shorts' => LandingIconEnum.shorts,
      'rage_bait' => LandingIconEnum.rageBait,
      'corrections' => LandingIconEnum.corrections,
      'memory' => LandingIconEnum.memory,
      'keywords' => LandingIconEnum.keywords,
      _ => LandingIconEnum.other,
    };
  }
}
