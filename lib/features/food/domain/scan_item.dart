import 'package:freezed_annotation/freezed_annotation.dart';

part 'scan_item.freezed.dart';
part 'scan_item.g.dart';

enum ScanConfidence { high, checkPortion }

@freezed
abstract class ScanItem with _$ScanItem {
  const factory ScanItem({
    required String id,
    required String name,
    required double grams,
    required double kcalPer100g,
    required double proteinPer100g,
    required double carbsPer100g,
    required double fatPer100g,
    required ScanConfidence confidence,

    /// Set when scan-food matched the name to a `foods` row.
    String? foodId,
  }) = _ScanItem;

  factory ScanItem.fromJson(Map<String, Object?> json) =>
      _$ScanItemFromJson(json);
}
