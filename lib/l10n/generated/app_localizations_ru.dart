// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Лауреаты Нобелевской премии';

  @override
  String get searchHint => 'Поиск по имени';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get tryAnotherQuery => 'Попробуйте другой запрос';

  @override
  String get category => 'Категория';

  @override
  String get year => 'Год';

  @override
  String get country => 'Страна';

  @override
  String get motivation => 'Мотивация';

  @override
  String get relatedLaureates => 'Другие лауреаты в этой категории';

  @override
  String get toggleTheme => 'Переключить тему';

  @override
  String get toggleLanguage => 'Сменить язык';

  @override
  String get errorLoading => 'Ошибка загрузки данных';

  @override
  String get retry => 'Повторить';

  @override
  String get categoryPhysics => 'Физика';

  @override
  String get categoryChemistry => 'Химия';

  @override
  String get categoryMedicine => 'Медицина';

  @override
  String get categoryLiterature => 'Литература';

  @override
  String get categoryPeace => 'Мир';

  @override
  String get categoryEconomics => 'Экономика';
}
