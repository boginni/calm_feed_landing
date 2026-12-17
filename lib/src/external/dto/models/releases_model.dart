import '../../../domain/dto/entities/browser_enum.dart';
import '../../../domain/dto/entities/releases_entity.dart';
import 'install_model.dart';

class ReleasesModel extends ReleasesEntity {
  const ReleasesModel({
    required super.version,
    required super.authorUrl,
    required super.installs,
  });

  /// Browsers this version of the page doesn't know are left out.
  factory ReleasesModel.fromJson(Map<String, dynamic> json) {
    final knownBrowsers = BrowserEnum.values.asNameMap();

    return ReleasesModel(
      version: json['version'],
      authorUrl: json['author_url'],
      installs: [
        for (final install in json['installs'] as List)
          if (knownBrowsers.containsKey(install['browser']))
            InstallModel.fromJson(install),
      ],
    );
  }
}
