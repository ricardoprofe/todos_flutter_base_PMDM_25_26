import 'package:flutter/material.dart';

class TodoProvider with ChangeNotifier {
  String _title = '';
  String _description = '';
  bool _isCompleted = false;
  String _id = '';

  String get title => _title;
  String get description => _description;
  bool get isCompleted => _isCompleted;
  String get id => _id;

  void  setId(String id) {
    _id = id;
  }

  void setTitle(String value) {
    _title = value;
    notifyListeners();
  }

  void setDescription(String value) {
    _description = value;
    notifyListeners();
  }

  void setIsCompleted(bool value) {
    _isCompleted = value;
    notifyListeners();
  }



  bool validateTodo() {
    return _title.isNotEmpty;
  }

  void clear() {
    _title = '';
    _description = '';
    _isCompleted = false;
    _id = '';
    notifyListeners();
  }

}