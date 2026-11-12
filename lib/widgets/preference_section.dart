import 'package:flutter/material.dart';
import '../viewmodels/cruise_viewmodel.dart';

class PreferenceSection extends StatelessWidget {
  final CruiseViewModel viewModel;
  const PreferenceSection({super.key, required this.viewModel});

  String _dateString(DateTime? date) {
    if (date == null) return 'Choose date';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  Future<void> _chooseDate(BuildContext context) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final current = viewModel.selectedDate;
    final result = await showDatePicker(
      context: context,
      initialDate: current != null && !current.isBefore(today) ? current : today,
      firstDate: today,
      lastDate: DateTime(today.year + 2, today.month, today.day),
      helpText: 'SELECT CRUISE DATE',
    );
    if (result != null) viewModel.setDate(result);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Card(
        elevation: 0,
        color: colors.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: colors.outlineVariant.withOpacity(0.45))),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Trip Preferences',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event_outlined),
              title: const Text('Cruise Date', style: TextStyle(fontSize: 13)),
              subtitle: const Text('Select your preferred date'),
              trailing: Text(_dateString(viewModel.selectedDate),
                  style: TextStyle(color: colors.primary, fontWeight: FontWeight.w700)),
              onTap: () => _chooseDate(context),
            ),
            const Divider(height: 12),
            Row(children: [
              const Icon(Icons.directions_boat_outlined),
              const SizedBox(width: 16),
              const Expanded(child: Text('Cruise Package', style: TextStyle(fontSize: 13))),
              Flexible(
                flex: 2,
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: viewModel.selectedPackage,
                  underline: const SizedBox.shrink(),
                  items: viewModel.cruise.packages.map((p) => DropdownMenuItem(
                    value: p,
                    child: Text(p, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12)),
                  )).toList(),
                  onChanged: (value) { if (value != null) viewModel.setPackage(value); },
                ),
              ),
            ]),
            const Divider(height: 12),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Dark Mode', style: TextStyle(fontSize: 13)),
              subtitle: const Text('Change the app theme'),
              value: viewModel.darkMode,
              onChanged: viewModel.setDarkMode,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  if (viewModel.selectedDate == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please select a cruise date first.')),
                    );
                    return;
                  }
                  showDialog<void>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Booking Selection'),
                      content: Text('Date: ${_dateString(viewModel.selectedDate)}\n'
                          'Package: ${viewModel.selectedPackage}\n\n'
                          'Demo only — no payment or reservation has been made.'),
                      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext),
                          child: const Text('OK'))],
                    ),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Review Selection'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
