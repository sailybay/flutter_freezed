import 'package:flutter/material.dart';
import '../../data/item_repository.dart';
import '../../models/item_dto.dart';

/// ViewModel для DetailsScreen.
///
/// Отвечает за загрузку одного товара по [id] из [ItemRepository].
class DetailsViewModel extends ChangeNotifier {
  DetailsViewModel({required ItemRepository repository, required String id})
    : _repository = repository,
      _id = id {
    _load();
  }

  final ItemRepository _repository;
  final String _id;

  // --- State ---
  ItemDto? _item;
  bool _isLoading = false;
  String? _error;

  // --- Getters ---
  ItemDto? get item => _item;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // --- Load ---
  Future<void> _load() async {
    _isLoading = true;
    notifyListeners();

    try {
      _item = await _repository.findById(_id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
