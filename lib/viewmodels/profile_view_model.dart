import 'package:flutter/material.dart';
import '../../storage/token_storage.dart';

/// ViewModel для ProfileScreen.
///
/// Отвечает за операции с токеном: чтение и удаление.
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel() {
    readToken();
  }

  // --- State ---
  String _tokenInfo = '...';
  bool _isLoading = false;

  // --- Getters ---
  String get tokenInfo => _tokenInfo;
  bool get isLoading => _isLoading;

  // --- Token ops ---
  Future<void> readToken() async {
    _isLoading = true;
    notifyListeners();

    final token = await TokenStorage.readToken();
    _tokenInfo = token ?? 'Токен не найден';
    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteToken() async {
    await TokenStorage.deleteToken();
    _tokenInfo = 'Токен удалён';
    notifyListeners();
  }
}
