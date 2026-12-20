import 'package:flutter/services.dart';

import 'repository_files_datasource.dart';

class BundledRepositoryFilesDatasource implements RepositoryFilesDatasource {
  const BundledRepositoryFilesDatasource(this.assets);

  final AssetBundle assets;

  @override
  Future<String> readText(String pathFromRoot) =>
      assets.loadString(pathFromRoot);
}
