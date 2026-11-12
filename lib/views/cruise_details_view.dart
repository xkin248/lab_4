import 'package:flutter/material.dart';
import '../viewmodels/cruise_viewmodel.dart';
import '../widgets/image_section.dart';
import '../widgets/title_section.dart';
import '../widgets/button_section.dart';
import '../widgets/text_section.dart';
import '../widgets/preference_section.dart';

/// VIEW: composes widgets and switches layout by OrientationBuilder.
class CruiseDetailsView extends StatelessWidget {
  final CruiseViewModel viewModel;
  const CruiseDetailsView({super.key, required this.viewModel});

  Widget _details(BuildContext context) {
    return ListView(children: [
      TitleSection(viewModel: viewModel),
      ButtonSection(cruise: viewModel.cruise),
      const Divider(height: 1, indent: 16, endIndent: 16),
      TextSection(description: viewModel.cruise.description),
      PreferenceSection(viewModel: viewModel),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sibu River Cruise & Heritage',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        actions: [
          IconButton(
            tooltip: 'About the app',
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Rajang River Cruise',
              children: [const Text('CSS3344 Lab 03 — Flutter MVVM demo.')],
            ),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: OrientationBuilder(builder: (context, orientation) {
        final landscape = orientation == Orientation.landscape;
        if (landscape) {
          return Row(children: [
            const Expanded(flex: 5, child: ImageSection(landscape: true)),
            VerticalDivider(width: 1, color: Theme.of(context).dividerColor),
            Expanded(flex: 6, child: _details(context)),
          ]);
        }
        return ListView(children: [
          const SizedBox(height: 235, child: ImageSection()),
          TitleSection(viewModel: viewModel),
          ButtonSection(cruise: viewModel.cruise),
          const Divider(height: 1, indent: 16, endIndent: 16),
          TextSection(description: viewModel.cruise.description),
          PreferenceSection(viewModel: viewModel),
        ]);
      }),
    );
  }
}
