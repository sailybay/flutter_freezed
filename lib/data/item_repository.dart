import '../models/item_dto.dart';

/// Абстрактный контракт репозитория товаров.
/// Позволяет легко заменить mock на реальный HTTP-источник.
abstract class ItemRepository {
  /// Возвращает список всех товаров.
  Future<List<ItemDto>> fetchAll();

  /// Возвращает товар по [id], или null если не найден.
  Future<ItemDto?> findById(String id);
}
