import 'package:flutter/material.dart';
import '../../data/item_repository.dart';
import '../../models/item_dto.dart';
import '../../storage/token_storage.dart';

/// ViewModel для HomeScreen.
///
/// Отвечает за:
///  - загрузку списка товаров через [ItemRepository]
///  - переключение локали (en/ru)
///  - сохранение и чтение токена через [TokenStorage]
class HomeViewModel extends ChangeNotifier {
  HomeViewModel({required ItemRepository repository})
    : _repository = repository {
    _init();
  }

  final ItemRepository _repository;

  // --- State ---
  List<ItemDto> _items = [];
  bool _isLoading = false;
  String? _error;
  String _locale = 'en';
  String _tokenStatus = '—';

  // --- Getters (View читает только через них) ---
  List<ItemDto> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get locale => _locale;
  String get tokenStatus => _tokenStatus;

  // --- Init ---
  Future<void> _init() async {
    await loadItems();
  }

  // --- Items ---
  Future<void> loadItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _items = await _repository.fetchAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- Locale ---
  void switchLocale() {
    _locale = _locale == 'en' ? 'ru' : 'en';
    notifyListeners();
  }

  // --- Token ---
  Future<void> saveToken() async {
    const demoToken = 'demo_jwt_token_12345abcde';
    await TokenStorage.saveToken(demoToken);
    _tokenStatus = '✅ Saved: $demoToken';
    notifyListeners();
  }

  Future<void> readToken() async {
    final token = await TokenStorage.readToken();
    _tokenStatus = token != null ? '🔑 Token: $token' : '❌ No token found';
    notifyListeners();
  }
}
