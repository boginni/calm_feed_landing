import '../../../domain/dto/entities/browser_enum.dart';
import '../../../domain/dto/entities/install_entity.dart';

class InstallModel extends InstallEntity {
  const InstallModel({required super.browser, super.url});

  factory InstallModel.fromJson(Map<String, dynamic> json) {
    return InstallModel(
      browser: BrowserEnum.values.byName(json['browser']),
      url: json['url'],
    );
  }
}
