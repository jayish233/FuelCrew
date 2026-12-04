import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';

part 'scan_state.freezed.dart';

/// No photo = pick one; photo + scanning = waiting on Gemini;
/// photo + items = the editable review sheet.
@freezed
abstract class ScanState with _$ScanState {
  const factory ScanState({
    Uint8List? photo,
    @Default('image/jpeg') String mime,
    @Default(false) bool scanning,
    List<ScanItem>? items,
    @Default(false) bool attachPhoto,
    @Default(false) bool saving,
  }) = _ScanState;
}
