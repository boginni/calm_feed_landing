import 'package:url_launcher/url_launcher.dart';

class DeviceRuntimeDatasource {
  const DeviceRuntimeDatasource();

  Future<void> openUrl(String url) async {
    final isOpened = await launchUrl(Uri.parse(url));

    if (!isOpened) {
      throw Exception('Could not open $url');
    }
  }
}
