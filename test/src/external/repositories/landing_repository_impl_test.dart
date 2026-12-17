import 'package:calm_feed_landing/src/domain/dto/entities/browser_enum.dart';
import 'package:calm_feed_landing/src/domain/dto/entities/landing_icon_enum.dart';
import 'package:calm_feed_landing/src/external/datasources/landing_datasource.dart';
import 'package:calm_feed_landing/src/external/datasources/repository_files_datasource.dart';
import 'package:calm_feed_landing/src/external/repositories/landing_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepositoryFilesDatasource extends Mock
    implements RepositoryFilesDatasource {}

void main() {
  const textsJson = '''
{
  "hero": {"title": "Title", "subtitle": "Subtitle"},
  "showcases": [
    {"icon": "not_in_this_build", "title": "A", "description": "B"}
  ],
  "features": {
    "title": "Features",
    "items": [
      {"icon": "rage_bait", "title": "C", "description": "D"},
      {"icon": "not_in_this_build", "title": "E", "description": "F"}
    ]
  },
  "install": {"title": "G", "description": "H"},
  "footer": "I"
}
''';
  const releasesJson = '''
{
  "version": "1.0.0",
  "author_url": "https://example.com",
  "installs": [
    {"browser": "chrome", "url": "https://example.com/chrome"},
    {"browser": "not_in_this_build", "url": "https://example.com/other"},
    {"browser": "firefox", "url": null}
  ]
}
''';

  late MockRepositoryFilesDatasource bundledFiles;
  late MockRepositoryFilesDatasource latestFiles;
  late LandingRepositoryImpl repository;

  setUp(() {
    bundledFiles = MockRepositoryFilesDatasource();
    latestFiles = MockRepositoryFilesDatasource();
    repository = LandingRepositoryImpl(
      bundledDatasource: LandingDatasource(bundledFiles),
      latestDatasource: LandingDatasource(latestFiles),
    );
  });

  test('given the files on GitHub '
      'when the latest landing is asked for '
      'then it has their texts and installs, whatever icons and browsers '
      'this build lacks', () async {
    when(
      () => latestFiles.readText('github_files/landing/pt.json'),
    ).thenAnswer((_) async => textsJson);
    when(
      () => latestFiles.readText('github_files/releases.json'),
    ).thenAnswer((_) async => releasesJson);

    final result = await repository.getLatestLanding('pt');

    final landing = result.success;
    expect(landing.texts.heroTitle, 'Title');
    expect(landing.texts.showcases.single.icon, LandingIconEnum.other);
    expect(landing.texts.features.map((feature) => feature.icon), [
      LandingIconEnum.rageBait,
      LandingIconEnum.other,
    ]);
    expect(
      landing.releases.installs.map((install) => install.browser),
      [BrowserEnum.chrome, BrowserEnum.firefox],
    );
    expect(landing.releases.installs.first.url, 'https://example.com/chrome');
    expect(landing.releases.installs.last.url, isNull);
    verifyNever(() => bundledFiles.readText(any()));
  });

  test('given GitHub out of reach '
      'when the latest landing is asked for '
      'then it is a failure', () async {
    when(() => latestFiles.readText(any())).thenThrow(Exception('offline'));

    final result = await repository.getLatestLanding('en');

    expect(result.isFailure, isTrue);
  });
}
