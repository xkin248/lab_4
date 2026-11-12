import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/cruise_model.dart';

class ButtonSection extends StatelessWidget {
  final CruiseModel cruise;
  const ButtonSection({super.key, required this.cruise});

  Future<void> _open(BuildContext context, Uri uri) async {
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) _message(context, 'No compatible app available.');
    } catch (_) {
      if (context.mounted) _message(context, 'Unable to open this action.');
    }
  }

  void _message(BuildContext context, String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        _action(context, Icons.call_outlined, 'CALL', () => _open(context, Uri.parse('tel:${cruise.phone}'))),
        _action(context, Icons.route_outlined, 'ROUTE', () => _open(
          context,
          Uri.parse('https://www.google.com/maps/search/?api=1&query=${cruise.latitude},${cruise.longitude}'),
        )),
        _action(context, Icons.share_outlined, 'SHARE', () async {
          await Clipboard.setData(ClipboardData(
            text: '${cruise.name} — ${cruise.location}. '
                'https://www.google.com/maps/search/?api=1&query=${cruise.latitude},${cruise.longitude}',
          ));
          if (context.mounted) _message(context, 'Cruise details copied to clipboard.');
        }),
      ]),
    );
  }

  Widget _action(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 20),
        label: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2)),
      ),
    );
  }
}
