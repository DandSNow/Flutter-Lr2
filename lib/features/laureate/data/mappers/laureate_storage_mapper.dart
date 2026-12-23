import '../../domain/laureate_model.dart';
import '../dto/laureate_storage_dto.dart';

extension LaureateStorageMapper on LaureateModel {
  LaureateStorageDto toStorageDto() => LaureateStorageDto(
    id: id,
    name: name,
    category: category,
    year: year,
    motivation: motivation,
    country: country,
  );
}

extension LaureateStorageDtoMapper on LaureateStorageDto {
  LaureateModel toModel() => LaureateModel(
    id: id,
    name: name,
    category: category,
    year: year,
    motivation: motivation,
    country: country,
  );
}
