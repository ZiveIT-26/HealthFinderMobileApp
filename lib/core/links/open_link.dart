import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../widgets/app_snack_bar.dart';

/// Opens [uri] in the app that handles it (dialer, mail, browser, maps).
/// Shows a snack bar when nothing could open it.
Future<void> openLink(BuildContext context, Uri uri) async {
  var ok = false;
  try {
    ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}

  if (!ok && context.mounted) {
    showAppSnackBar(context, AppLocalizations.of(context).coreLinkOpenFailed);
  }
}

/// Dialer with [number].
Uri phoneUri(String number) => Uri(scheme: 'tel', path: number);

/// Mail app with [address].
Uri emailUri(String address) => Uri(scheme: 'mailto', path: address);

/// Map search for [address] (opens the maps app when installed).
Uri mapsUri(String address) => Uri.https(
      'www.google.com',
      '/maps/search/',
      {'api': '1', 'query': address.replaceAll('\n', ', ')},
    );

/// The backend may send "example.com" without a scheme, which can't be
/// launched. Null for an empty or invalid value.
Uri? websiteUri(String raw) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  final withScheme = value.startsWith('http') ? value : 'https://$value';
  final uri = Uri.tryParse(withScheme);
  return (uri == null || uri.host.isEmpty) ? null : uri;
}
