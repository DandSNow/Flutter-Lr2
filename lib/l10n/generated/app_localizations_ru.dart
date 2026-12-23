// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Лауреаты Нобеля';

  @override
  String get errorLoading => 'Ошибка загрузки данных';

  @override
  String get retry => 'Повторить';

  @override
  String get searchHint => 'Поиск по имени';

  @override
  String get toggleTheme => 'Сменить тему';

  @override
  String get toggleLanguage => 'Сменить язык';

  @override
  String get category => 'Категория';

  @override
  String get year => 'Год';

  @override
  String get country => 'Страна';

  @override
  String get motivation => 'Мотивация';

  @override
  String get relatedLaureates => 'Связанные лауреаты';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get tryAnotherQuery => 'Попробуйте другой запрос';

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

  @override
  String get favoritesTab => 'Избранное';

  @override
  String get allTab => 'Лауреаты';

  @override
  String get cachedDataBanner => 'Показаны сохранённые данные';

  @override
  String get exportFavorites => 'Экспортировать избранное';

  @override
  String favoritesExportedWeb(String name) {
    return 'Файл $name скачан';
  }

  @override
  String favoritesExportedPath(String path) {
    return 'Файл сохранён: $path';
  }

  @override
  String get favoritesExportError => 'Ошибка экспорта';

  @override
  String get favoritesEmpty => 'В избранном пока пусто';

  @override
  String get selectLaureateHint => 'Выберите лауреата';

  @override
  String get toggleFavorite => 'В избранное';
}
