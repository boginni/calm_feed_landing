import 'browser_enum.dart';

class InstallEntity {
  const InstallEntity({required this.browser, this.url});

  final BrowserEnum browser;

  /// Null until the extension is in that browser's store.
  final String? url;
}
