import 'package:flutter/material.dart';

class NavProvider extends ChangeNotifier {
  var pageIndex = 0;

  void changePage(value) {
    pageIndex = value;
    notifyListeners();
  }
}
