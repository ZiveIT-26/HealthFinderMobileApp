import 'package:material_ui/material_ui.dart';

import '../../../../core/data/repositories.dart';
import '../../../ai_chat/data/models/chat_cache.dart';

/// Reads a clinic from the chat cache on this phone (so it opens offline)
/// and builds the page with it; the same for both modes.
///
/// [builder] gets null when the clinic is not saved on this phone;
/// [loading] is shown while it is read.
class ClinicLoader extends StatefulWidget {
  const ClinicLoader({
    super.key,
    required this.clinicId,
    required this.builder,
    required this.loading,
  });

  final String clinicId;
  final Widget Function(BuildContext context, CachedClinic? clinic) builder;
  final Widget loading;

  @override
  State<ClinicLoader> createState() => _ClinicLoaderState();
}

class _ClinicLoaderState extends State<ClinicLoader> {
  Future<CachedClinic?>? _clinic;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _clinic ??= RepositoriesScope.of(context).chatCache.clinic(widget.clinicId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<CachedClinic?>(
      future: _clinic,
      builder: (context, snapshot) => snapshot.connectionState == ConnectionState.done
          ? widget.builder(context, snapshot.data)
          : widget.loading,
    );
  }
}

/// The text shown when the clinic is not on this phone.
const clinicNotFoundText =
    'This clinic is not saved on this phone. Ask the assistant again to find it.';
