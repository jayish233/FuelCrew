import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/data/food_repository.dart';
import 'package:fuelcrew/features/food/domain/add_food_state.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_food_controller.g.dart';

@riverpod
class AddFoodController extends _$AddFoodController {
  @override
  AddFoodState build(MealType meal) {
    ref.watch(foodRepositoryProvider);
    final foods = _search('paneer', FoodTab.all);
    return AddFoodState(
      meal: meal,
      query: 'paneer',
      tab: FoodTab.all,
      foods: foods,
      selectedId: foods.isEmpty ? null : foods.first.id,
      servingLabel: '150 g',
    );
  }

  void setQuery(String query) {
    final foods = _search(query, state.tab);
    state = state.copyWith(
      query: query,
      foods: foods,
      selectedId: _keepSelection(foods),
    );
  }

  void setTab(FoodTab tab) {
    final foods = _search(state.query, tab);
    state = state.copyWith(
      tab: tab,
      foods: foods,
      selectedId: _keepSelection(foods),
    );
  }

  void selectFood(String id) {
    FoodItem? food;
    for (final item in state.foods) {
      if (item.id == id) {
        food = item;
      }
    }
    final label = food == null
        ? state.servingLabel
        : servingFor(food, state.servingLabel).label;
    state = state.copyWith(selectedId: id, servingLabel: label);
  }

  void selectServing(String label) {
    state = state.copyWith(servingLabel: label);
  }

  List<FoodItem> _search(String query, FoodTab tab) {
    final result = ref
        .read(foodRepositoryProvider)
        .search(query: query, tab: tab);
    return switch (result) {
      Success(:final value) => value,
      Failure() => const [],
    };
  }

  String? _keepSelection(List<FoodItem> foods) {
    for (final food in foods) {
      if (food.id == state.selectedId) {
        return food.id;
      }
    }
    return foods.isEmpty ? null : foods.first.id;
  }
}
