import 'package:flutter/material.dart';
import 'package:nobel_laureates/l10n/generated/app_localizations.dart';
import 'package:nobel_laureates/features/laureate/domain/laureate_model.dart';

extension LaureatePresentation on LaureateModel {
  String localizedCategory(AppLocalizations l) {
    switch (category) {
      case 'physics':    return l.categoryPhysics;
      case 'chemistry':  return l.categoryChemistry;
      case 'medicine':   return l.categoryMedicine;
      case 'literature': return l.categoryLiterature;
      case 'peace':      return l.categoryPeace;
      case 'economics':  return l.categoryEconomics;
      default:           return category;
    }
  }
}