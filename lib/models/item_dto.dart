import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_dto.freezed.dart';
part 'item_dto.g.dart';

/// DTO модель товара.
/// Freezed генерирует:
///  - copyWith, ==, hashCode, toString, map, when, ...
/// json_serializable генерирует:
///  - fromJson / toJson
@freezed
abstract class ItemDto with _$ItemDto {
  const factory ItemDto({
    required String id,
    required String name,
    required String imageUrl,
    required double price,
    required String currency,
    required DateTime createdAt,
    @Default(0) int rating,
    String? description,
  }) = _ItemDto;

  /// fromJson — десериализация из Map (например, ответ API)
  factory ItemDto.fromJson(Map<String, dynamic> json) =>
      _$ItemDtoFromJson(json);
}
