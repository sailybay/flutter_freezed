// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemDto _$ItemDtoFromJson(Map<String, dynamic> json) => _ItemDto(
  id: json['id'] as String,
  name: json['name'] as String,
  imageUrl: json['imageUrl'] as String,
  price: (json['price'] as num).toDouble(),
  currency: json['currency'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  rating: (json['rating'] as num?)?.toInt() ?? 0,
  description: json['description'] as String?,
);

Map<String, dynamic> _$ItemDtoToJson(_ItemDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'imageUrl': instance.imageUrl,
  'price': instance.price,
  'currency': instance.currency,
  'createdAt': instance.createdAt.toIso8601String(),
  'rating': instance.rating,
  'description': instance.description,
};
