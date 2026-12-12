// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nobel Laureates';

  @override
  String get searchHint => 'Search by name';

  @override
  String get nothingFound => 'Nothing found';

  @override
  String get tryAnotherQuery => 'Try another query';

  @override
  String get category => 'Category';

  @override
  String get year => 'Year';

  @override
  String get country => 'Country';

  @override
  String get motivation => 'Motivation';

  @override
  String get relatedLaureates => 'Other laureates in this category';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get toggleLanguage => 'Switch language';

  @override
  String get errorLoading => 'Failed to load data';

  @override
  String get retry => 'Retry';

  @override
  String get categoryPhysics => 'Physics';

  @override
  String get categoryChemistry => 'Chemistry';

  @override
  String get categoryMedicine => 'Medicine';

  @override
  String get categoryLiterature => 'Literature';

  @override
  String get categoryPeace => 'Peace';

  @override
  String get categoryEconomics => 'Economics';
}
