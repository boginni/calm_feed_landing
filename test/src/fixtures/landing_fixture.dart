import 'package:calm_feed_landing/src/domain/dto/entities/browser_enum.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/install_entity.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/landing_entity.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/landing_feature_entity.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/landing_icon_enum.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/landing_showcase_entity.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/landing_texts_entity.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/releases_entity.dart';

LandingEntity landingFixture({String heroTitle = 'Hero', String? chromeUrl}) {
  return LandingEntity(
    texts: LandingTextsEntity(
      heroTitle: heroTitle,
      heroSubtitle: 'Subtitle',
      showcases: const [
        LandingShowcaseEntity(
          icon: LandingIconEnum.layers,
          title: 'Showcase',
          description: 'Showcase description',
        ),
      ],
      featuresTitle: 'All features',
      features: const [
        LandingFeatureEntity(
          icon: LandingIconEnum.youtube,
          title: 'Feature',
          description: 'Feature description',
        ),
      ],
      installTitle: 'Install',
      installDescription: 'Install description',
      footer: 'Footer',
    ),
    releases: ReleasesEntity(
      version: '0.5.0',
      authorUrl: 'https://example.com/author',
      installs: [
        InstallEntity(browser: BrowserEnum.chrome, url: chromeUrl),
        const InstallEntity(browser: BrowserEnum.firefox),
      ],
    ),
  );
}
