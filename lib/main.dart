import 'package:flutter/material.dart';
import 'viewmodels/cruise_viewmodel.dart';
import 'views/cruise_details_view.dart';

void main() => runApp(const RajangCruiseApp());

class RajangCruiseApp extends StatefulWidget {
  const RajangCruiseApp({super.key});

  @override
  State<RajangCruiseApp> createState() => _RajangCruiseAppState();
}

class _RajangCruiseAppState extends State<RajangCruiseApp> {
  final CruiseViewModel _viewModel = CruiseViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) => MaterialApp(
        title: 'Rajang River Cruise',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff4350c8)),
          scaffoldBackgroundColor: const Color(0xfffcfcff),
          appBarTheme: const AppBarTheme(centerTitle: false),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xff929cff), brightness: Brightness.dark),
        ),
        themeMode: _viewModel.darkMode ? ThemeMode.dark : ThemeMode.light,
        home: CruiseDetailsView(viewModel: _viewModel),
      ),
    );
  }
}
