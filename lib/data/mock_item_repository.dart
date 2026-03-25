import '../models/item_dto.dart';
import 'item_repository.dart';
import 'mock_data.dart';

/// Реализация [ItemRepository] на основе локальных mock-данных.
/// В реальном приложении заменяется на HttpItemRepository.
class MockItemRepository implements ItemRepository {
  // Имитируем небольшую задержку «сети»
  static const _fakeDelay = Duration(milliseconds: 300);

  @override
  Future<List<ItemDto>> fetchAll() async {
    await Future.delayed(_fakeDelay);
    return mockItems;
  }

  @override
  Future<ItemDto?> findById(String id) async {
    await Future.delayed(_fakeDelay);
    return mockItems.where((e) => e.id == id).firstOrNull;
  }
}
