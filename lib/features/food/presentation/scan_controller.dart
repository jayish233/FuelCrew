import 'package:fuelcrew/features/food/data/food_repository.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scan_controller.g.dart';

@riverpod
class ScanController extends _$ScanController {
  @override
  List<ScanItem> build() => ref.watch(foodRepositoryProvider).sampleScan();

  void changeGrams(String id, double grams) {
    final next = grams < 0 ? 0.0 : grams;
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(grams: next) else item,
    ];
  }

  void addMissedItem() {
    final index = state.length + 1;
    state = [
      ...state,
      ScanItem(
        id: 'scan-missed-$index',
        name: 'Added item',
        grams: 50,
        kcalPer100g: 120,
        proteinPer100g: 4,
        carbsPer100g: 12,
        fatPer100g: 6,
        confidence: ScanConfidence.checkPortion,
      ),
    ];
  }
}
