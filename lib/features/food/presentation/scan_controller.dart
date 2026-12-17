import 'dart:typed_data';

import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/data/food_repository.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:fuelcrew/features/food/domain/scan_state.dart';
import 'package:fuelcrew/features/food/presentation/log_factory.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/presentation/today_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scan_controller.g.dart';

@riverpod
class ScanController extends _$ScanController {
  @override
  ScanState build() => const ScanState();

  /// Sends the photo to the AI scan. Returns an error for a toast, or null.
  Future<String?> scan(Uint8List photo, String mime) async {
    state = ScanState(photo: photo, mime: mime, scanning: true);
    final result = await ref
        .read(foodRepositoryProvider)
        .scanPhoto(photo, mime);
    if (!ref.mounted || !identical(state.photo, photo)) {
      return null; // screen closed, or a newer photo replaced this one
    }
    switch (result) {
      case Success(:final value):
        state = state.copyWith(scanning: false, items: value);
        return value.isEmpty ? 'No food found in that photo.' : null;
      case Failure(:final message):
        state = const ScanState();
        return message;
    }
  }

  void setAttachPhoto({required bool attach}) =>
      state = state.copyWith(attachPhoto: attach);

  void changeGrams(String id, double grams) {
    final next = grams < 0 ? 0.0 : grams;
    state = state.copyWith(
      items: [
        for (final item in state.items ?? const <ScanItem>[])
          if (item.id == id) item.copyWith(grams: next) else item,
      ],
    );
  }

  void addMissedItem() {
    final items = state.items ?? const <ScanItem>[];
    state = state.copyWith(
      items: [
        ...items,
        ScanItem(
          id: 'scan-missed-${items.length + 1}',
          name: 'Added item',
          grams: 50,
          kcalPer100g: 120,
          proteinPer100g: 4,
          carbsPer100g: 12,
          fatPer100g: 6,
          confidence: ScanConfidence.checkPortion,
        ),
      ],
    );
  }

  /// The only place AI scan rows become logs: the user's button press.
  /// A failed photo upload still logs the meal, just without the photo.
  Future<({bool logged, String message})> logAll(MealType meal) async {
    final items = [
      for (final item in state.items ?? const <ScanItem>[])
        if (item.grams > 0) item,
    ];
    if (items.isEmpty) {
      return (logged: false, message: 'Nothing to log');
    }
    if (state.saving) {
      return (logged: false, message: 'Saving…');
    }
    state = state.copyWith(saving: true);
    String? photoPath;
    String? photoError;
    if (state.photo case final photo? when state.attachPhoto) {
      final uploaded = await ref
          .read(foodRepositoryProvider)
          .uploadMealPhoto(photo, state.mime);
      if (!ref.mounted) {
        return (logged: false, message: '');
      }
      switch (uploaded) {
        case Success(:final value):
          photoPath = value;
        case Failure(:final message):
          photoError = message;
      }
    }
    final date = ref.read(todayControllerProvider).date;
    final error = await ref.read(todayControllerProvider.notifier).addLogs([
      for (final item in items)
        logFromScan(item: item, meal: meal, date: date, photoPath: photoPath),
    ]);
    if (!ref.mounted) {
      return (logged: error == null, message: '');
    }
    state = state.copyWith(saving: false);
    if (error != null) {
      return (logged: false, message: error);
    }
    return (
      logged: true,
      message: photoError == null
          ? 'Logged to ${meal.label}'
          : 'Logged to ${meal.label} without the photo: $photoError',
    );
  }
}
