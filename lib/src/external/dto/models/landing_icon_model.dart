import '../../../domain/dto/entities/landing_icon_enum.dart';

class LandingIconModel {
  const LandingIconModel(this.name);

  final Object? name;

  /// Returns the [LandingIconEnum], or [LandingIconEnum.other] for one this
  /// page doesn't know.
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
