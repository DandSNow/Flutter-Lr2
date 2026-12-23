import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../laureate/data/mappers/laureate_storage_mapper.dart';
import '../../laureate/domain/laureate_model.dart';

Future<String> exportFavoritesFile(List<LaureateModel> favorites) async {
  try {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}${Platform.pathSeparator}favorites.json');
    final payload = favorites
        .map((e) => e.toStorageDto().toJson())
        .toList(growable: false);
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload),
    );
    return file.path;
  } catch (e) {
    return 'ERROR:$e';
  }
}
