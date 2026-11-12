import 'package:flutter/material.dart';
import '../models/cruise_model.dart';

/// VIEWMODEL: state and actions shared by all responsive views.
class CruiseViewModel extends ChangeNotifier {
  final CruiseModel cruise;
  CruiseViewModel({this.cruise = CruiseModel.rajangRiver})
      : _starCount = cruise.initialStars,
        _selectedPackage = cruise.packages.first;

  late int _starCount;
  late String _selectedPackage;
  DateTime? _selectedDate;
  bool _darkMode = false;
  bool _starred = false;

  int get starCount => _starCount;
  String get selectedPackage => _selectedPackage;
  DateTime? get selectedDate => _selectedDate;
  bool get darkMode => _darkMode;
  bool get starred => _starred;

  void toggleStar() {
    _starred = !_starred;
    _starCount += _starred ? 1 : -1;
    notifyListeners();
  }

  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setPackage(String value) {
    if (cruise.packages.contains(value)) {
      _selectedPackage = value;
      notifyListeners();
    }
  }

  void setDarkMode(bool value) {
    _darkMode = value;
    notifyListeners();
  }
}
