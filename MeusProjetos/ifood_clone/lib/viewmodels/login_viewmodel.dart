import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService;

  LoginViewModel(this._authService);

  String email = '';
  String password = '';
  bool isLoading = false;
  String? error;

  void setEmail(String value) {
    email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    password = value;
    notifyListeners();
  }

  Future<bool> login() async {
    try {
      isLoading = true;
      notifyListeners();
      final user = await _authService.login(email, password);
      return user != null;
    } catch (e) {
      error = 'Login falhou. Verifique suas credenciais.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
