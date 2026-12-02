import '../../../core/links/open_link.dart';

/// The e-VÚC register of healthcare facilities of Košický kraj, the source of
/// the backend's `find_medical_facility` results.
final registerUri = Uri.parse(
  'https://www.geoportalksk.sk/home/zdravotnictvo-kosickeho-kraja/',
);

/// A Google Maps link ("https://www.google.com/maps/search/..."). The backend
/// sends one for register facilities with coordinates.
bool isMapLink(Uri uri) =>
    (uri.host.startsWith('google.') || uri.host.contains('.google.')) &&
    uri.path.startsWith('/maps');

/// Where a clinic's data comes from, for the "Source" line.
typedef ClinicSource = ({String label, Uri uri});

/// The source of a clinic by its `url` from the backend: the register for
/// its map links and register page, otherwise the site the link is on
/// (zoznam-lekarov.sk). Null for an empty or invalid url.
ClinicSource? clinicSource(String url) {
  final uri = websiteUri(url);
  if (uri == null) return null;
  if (isMapLink(uri) || uri.host == registerUri.host) {
    return (label: 'e-VÚC registry', uri: registerUri);
  }
  return (label: uri.host.replaceFirst(RegExp(r'^www\.'), ''), uri: uri);
}

/// The way to a clinic: its point on the map when the backend sent one,
/// otherwise a map search for its address.
Uri directionsUri(String url, String address) {
  final uri = websiteUri(url);
  return uri != null && isMapLink(uri) ? uri : mapsUri(address);
}

/// The backend sends several phones or emails in one field:
/// "+421 917600777, +421 940655677". Each one is a link of its own.
List<String> splitContacts(String? value) => [
      for (final part in (value ?? '').split(RegExp(r'[,;]')))
        if (part.trim().isNotEmpty) part.trim(),
    ];
