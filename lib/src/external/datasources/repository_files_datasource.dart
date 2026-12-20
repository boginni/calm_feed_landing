abstract interface class RepositoryFilesDatasource {
  Future<String> readText(String pathFromRoot);
}
