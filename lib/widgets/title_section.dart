import 'package:flutter/material.dart';
import '../viewmodels/cruise_viewmodel.dart';

class TitleSection extends StatelessWidget {
  final CruiseViewModel viewModel;
  const TitleSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(viewModel.cruise.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Row(children: [
                  Icon(Icons.location_on_outlined, color: colors.primary, size: 16),
                  const SizedBox(width: 4),
                  Flexible(child: Text(viewModel.cruise.location,
                      style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12))),
                ]),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Semantics(
            label: 'Favorite; star count ${viewModel.starCount}',
            child: Material(
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: viewModel.toggleStar,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(viewModel.starred ? Icons.star : Icons.star_border,
                        color: const Color(0xffb77913), size: 20),
                    const SizedBox(width: 4),
                    Text('${viewModel.starCount}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
