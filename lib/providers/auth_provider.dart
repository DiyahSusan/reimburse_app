import 'package:flutter/material.dart';
import '../data/datasources/remote_datasource.dart';

class AuthProvider extends ChangeNotifier{
  final RemoteDatasource _remoteDatasource = RemoteDatasource();
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> login(String username, String password) async{
    _isLoading = true;
    notifyListeners();

    bool isSuccess = await _remoteDatasource.loginMock(username, password);

    _isLoading = false;
    notifyListeners();

    return isSuccess;
  }
}