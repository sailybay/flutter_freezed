// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter Demo';

  @override
  String get homeTitle => 'Products';

  @override
  String get detailsTitle => 'Product Details';

  @override
  String get profileTitle => 'Profile';

  @override
  String get switchLocale => 'Switch to Russian';

  @override
  String get saveToken => 'Save Token';

  @override
  String get readToken => 'Read Token';

  @override
  String get tokenSaved => 'Token saved!';

  @override
  String get tokenNotFound => 'No token found';

  @override
  String get tokenLabel => 'Token';

  @override
  String get noToken => 'No token saved';

  @override
  String itemId(String id) {
    return 'ID: $id';
  }

  @override
  String get itemPrice => 'Price';

  @override
  String get itemDate => 'Created';

  @override
  String get goToProfile => 'Go to Profile';

  @override
  String get backToHome => 'Back to Home';
}
