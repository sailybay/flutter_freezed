// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Flutter Демо';

  @override
  String get homeTitle => 'Товары';

  @override
  String get detailsTitle => 'Детали товара';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get switchLocale => 'Переключить на английский';

  @override
  String get saveToken => 'Сохранить токен';

  @override
  String get readToken => 'Читать токен';

  @override
  String get tokenSaved => 'Токен сохранён!';

  @override
  String get tokenNotFound => 'Токен не найден';

  @override
  String get tokenLabel => 'Токен';

  @override
  String get noToken => 'Токен не сохранён';

  @override
  String itemId(String id) {
    return 'ID: $id';
  }

  @override
  String get itemPrice => 'Цена';

  @override
  String get itemDate => 'Создан';

  @override
  String get goToProfile => 'Перейти в профиль';

  @override
  String get backToHome => 'На главную';
}
