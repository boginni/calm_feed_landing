import 'package:dio/dio.dart';

import 'repository_files_datasource.dart';

class GithubRepositoryFilesDatasource implements RepositoryFilesDatasource {
  const GithubRepositoryFilesDatasource(this.dio);

  final Dio dio;

  @override
  Future<String> readText(String pathFromRoot) async {
    final response = await dio.get<String>(
      '/$pathFromRoot',
      options: Options(responseType: ResponseType.plain),
    );

    return response.data!;
  }
}
