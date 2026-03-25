import '../models/item_dto.dart';

/// Демо-данные (имитация ответа API)
final List<Map<String, dynamic>> mockJsonList = [
  {
    'id': '1',
    'name': 'MacBook Pro 16"',
    'imageUrl':
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?q=80&w=1000&auto=format&fit=crop',
    'price': 249999.0,
    'currency': 'RUB',
    'createdAt': '2024-01-15T10:30:00.000Z',
    'rating': 5,
    'description':
        'Мощный ноутбук на базе чипа Apple M3 Pro, 18 ГБ объединенной памяти и 512 ГБ SSD. Идеальный инструмент для профессионалов.',
  },
  {
    'id': '2',
    'name': 'Sony WH-1000XM5',
    'imageUrl':
        'https://images.unsplash.com/photo-1648447226217-380695de98b0?q=80&w=1000&auto=format&fit=crop',
    'price': 29990.0,
    'currency': 'RUB',
    'createdAt': '2024-02-20T14:00:00.000Z',
    'rating': 4,
    'description':
        'Лучшие в индустрии беспроводные наушники с активным шумоподавлением, Hi-Res звуком и 30 часами работы от аккумулятора.',
  },
  {
    'id': '3',
    'name': 'Samsung Galaxy S24 Ultra',
    'imageUrl':
        'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?q=80&w=1000&auto=format&fit=crop',
    'price': 109990.0,
    'currency': 'RUB',
    'createdAt': '2024-03-01T09:00:00.000Z',
    'rating': 5,
    'description':
        'Ультимативный флагман на Android с процессором Snapdragon 8 Gen 3, камерой 200 Мп и встроенным пером S Pen.',
  },
  {
    'id': '4',
    'name': 'iPad Pro 13" M4',
    'imageUrl':
        'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?q=80&w=1000&auto=format&fit=crop',
    'price': 129990.0,
    'currency': 'RUB',
    'createdAt': '2024-04-10T11:45:00.000Z',
    'rating': 5,
    'description':
        'Самый тонкий продукт Apple с невероятным OLED-дисплеем Ultra Retina XDR и мощнейшим чипом M4.',
  },
  {
    'id': '5',
    'name': 'DJI Mini 4 Pro',
    'imageUrl':
        'https://images.unsplash.com/photo-1506941433945-99a2f4733b3c?q=80&w=1000&auto=format&fit=crop',
    'price': 74990.0,
    'currency': 'RUB',
    'createdAt': '2024-05-05T08:00:00.000Z',
    'rating': 4,
    'description':
        'Миниатюрный дрон с профессиональными возможностями: съемка 4K HDR, датчики облета препятствий и вес менее 249г.',
  },
];

/// Преобразуем mock JSON в список DTO через fromJson
List<ItemDto> get mockItems =>
    mockJsonList.map((json) => ItemDto.fromJson(json)).toList();
