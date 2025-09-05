import 'package:flutter/foundation.dart';

class SavingProvider extends ChangeNotifier {
  double _target = 0;
  int _days = 0;
  bool _isWeekly = false;

  double get target => _target;
  int get days => _days;
  bool get isWeekly => _isWeekly;

  double get perPeriod {
    if (_days == 0) return 0;
    return _isWeekly ? _target / (_days / 7) : _target / _days;
  }

  void setPlan(double target, int days, bool isWeekly) {
    _target = target;
    _days = days;
    _isWeekly = isWeekly;
    notifyListeners();
  }
}
