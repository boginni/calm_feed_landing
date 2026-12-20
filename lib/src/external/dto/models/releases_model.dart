import '../../../domain/dto/entities/browser_enum.dart';
import '../../../domain/dto/entities/releases_entity.dart';
import 'install_model.dart';

class ReleasesModel extends ReleasesEntity {
  const ReleasesModel({
    required super.version,
    required super.authorUrl,
    required super.installs,
  });

  factory ReleasesModel.fromJson(Map<String, dynamic> json) {
    final knownBrowsers = BrowserEnum.values.asNameMap();
    final installs = json['installs'] as List;
    final installsOfKnownBrowsers = installs.where(
      (install) => knownBrowsers.containsKey(install['browser']),
    );

    return ReleasesModel(
      version: json['version'],
      authorUrl: json['author_url'],
      installs: [
        for (final install in installsOfKnownBrowsers)
          InstallModel.fromJson(install),
      ],
    );
  }
}
