import 'dart:convert';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import '../../laureate/data/mappers/laureate_storage_mapper.dart';
import '../../laureate/domain/laureate_model.dart';

Future<String> exportFavoritesFile(List<LaureateModel> favorites) async {
  try {
    final payload = favorites
        .map((e) => e.toStorageDto().toJson())
        .toList(growable: false);
    final jsonString = const JsonEncoder.withIndent('  ').convert(payload);

    final blob = web.Blob(
      [jsonString.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json'),
    );
    final url = web.URL.createObjectURL(blob);

    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = 'favorites.json';
    anchor.click();
    web.URL.revokeObjectURL(url);

    return 'favorites.json';
  } catch (e) {
    return 'ERROR:$e';
  }
}
