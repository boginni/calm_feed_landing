import 'browser_enum.dart';

class InstallEntity {
  const InstallEntity({required this.browser, this.url});

  final BrowserEnum browser;

  /// The extension's page in the [browser]'s store, null until published there.
  final String? url;
}
