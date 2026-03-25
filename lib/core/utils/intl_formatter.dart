import 'package:intl/intl.dart';

/// Утилита форматирования дат и валюты через пакет `intl`.
/// Изолирует логику форматирования от слоя UI.
abstract final class IntlFormatter {
  /// Форматирует [amount] как валюту для заданной [locale].
  /// [currencyCode] — ISO-код валюты (например, 'RUB', 'USD').
  static String formatCurrency(
    double amount, {
    required String locale,
    required String currencyCode,
  }) {
    final symbol = _currencySymbol(currencyCode);
    return NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: 0,
    ).format(amount);
  }

  /// Форматирует [date] в читаемую строку для заданной [locale].
  static String formatDate(DateTime date, {required String locale}) {
    final pattern = locale == 'ru_RU' ? 'd MMMM yyyy' : 'MMMM d, yyyy';
    return DateFormat(pattern, locale).format(date);
  }

  /// Форматирует [date] с временем (используется в деталях).
  static String formatDateTime(DateTime date, {required String locale}) {
    final pattern = locale == 'ru_RU'
        ? 'd MMMM yyyy, HH:mm'
        : 'MMMM d, yyyy, HH:mm';
    return DateFormat(pattern, locale).format(date);
  }

  static String _currencySymbol(String code) {
    const map = {'RUB': '₽', 'USD': '\$', 'EUR': '€'};
    return map[code] ?? code;
  }

  /// Конвертирует короткий код локали ('en'/'ru') в полный ('en_US'/'ru_RU').
  static String toFullLocale(String shortLocale) {
    const map = {'en': 'en_US', 'ru': 'ru_RU'};
    return map[shortLocale] ?? 'en_US';
  }
}
