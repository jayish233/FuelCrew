import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_controller.g.dart';

@Riverpod(keepAlive: true)
class TodayController extends _$TodayController {
  @override
  TodayData build() => ref.watch(todayRepositoryProvider).initial();

  void addGlass() {
    if (state.waterGlasses >= state.waterGoal) {
      return;
    }
    state = state.copyWith(waterGlasses: state.waterGlasses + 1);
  }

  void addLog(FoodLog log) {
    state = state.copyWith(logs: [...state.logs, log]);
  }

  void addLogs(List<FoodLog> logs) {
    state = state.copyWith(logs: [...state.logs, ...logs]);
  }
}
