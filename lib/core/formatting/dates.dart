import 'package:intl/intl.dart';

/// "Jun 15, 1987" in English, "15. 6. 1987" in Slovak.
/// [locale] is `AppLocalizations.of(context).localeName`.
String formatDate(DateTime date, String locale) => DateFormat.yMMMd(locale).format(date);
