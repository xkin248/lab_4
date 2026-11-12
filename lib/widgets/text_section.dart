import 'package:flutter/material.dart';

class TextSection extends StatelessWidget {
  final String description;
  const TextSection({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('About the Destination',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 9),
        Text(description, style: TextStyle(
          height: 1.55, fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant,
        )),
      ]),
    );
  }
}
