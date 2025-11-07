import 'package:flutter/material.dart';

class EmployeeIdProvider extends ChangeNotifier {
  late String _employeeId;

  String get employeeId => _employeeId;

  void setEmployeeId(String employeeId) {
    _employeeId = employeeId;
    notifyListeners();
  }
}
