import 'dart:async';

import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/data/food_repository.dart';
import 'package:fuelcrew/features/food/domain/add_food_state.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_food_controller.g.dart';

@riverpod
class AddFoodController extends _$AddFoodController {
  /// Bumped per search; only the newest response may update the list.
  int _latest = 0;

  /// Wait after the last keystroke before asking Open Food Facts, which
  /// allows only ~10 searches a minute. Tests set it to zero.
  static Duration offDelay = const Duration(milliseconds: 400);
  Timer? _offTimer;

  @override
  AddFoodState build(MealType meal) {
    ref
      ..watch(foodRepositoryProvider)
      ..onDispose(() => _offTimer?.cancel());
    unawaited(_search('', FoodTab.all));
    return AddFoodState(
      meal: meal,
      query: '',
      tab: FoodTab.all,
      foods: const [],
      selectedId: null,
      servingLabel: '150 g',
    );
  }

  void setQuery(String query) {
    state = state.copyWith(query: query);
    unawaited(_search(query, state.tab));
  }

  void setTab(FoodTab tab) {
    state = state.copyWith(tab: tab);
    unawaited(_search(state.query, tab));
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

  /// Looks up a scanned code and selects the food. Returns a message to
  /// toast, or null when the food is now selected.
  Future<String?> lookupBarcode(String barcode) async {
    final result = await ref
        .read(foodRepositoryProvider)
        .findByBarcode(barcode);
    if (!ref.mounted) {
      return null;
    }
    switch (result) {
      case Failure(:final message):
        return message;
      case Success(value: null):
        return 'No product found for $barcode';
      case Success(value: final FoodItem food):
        _showOnTop(food);
        state = state.copyWith(scannedFoodId: food.id);
        return null;
    }
  }

  /// Saves a custom food and selects it. Returns a message to toast, or null.
  Future<String?> createFood(FoodItem food) async {
    final result = await ref.read(foodRepositoryProvider).createFood(food);
    if (!ref.mounted) {
      return null;
    }
    switch (result) {
      case Failure(:final message):
        return message;
      case Success(value: final created):
        _showOnTop(created);
        return null;
    }
  }

  /// Saves edits to one of the user's foods. Returns a message to toast, or
  /// null.
  Future<String?> updateFood(FoodItem food) async {
    final result = await ref.read(foodRepositoryProvider).updateFood(food);
    if (!ref.mounted) {
      return null;
    }
    switch (result) {
      case Failure(:final message):
        return message;
      case Success(value: final saved):
        final old = state.foods.where((f) => f.id == food.id).firstOrNull;
        _replace(food.id, saved.copyWith(favorite: old?.favorite ?? false));
        final serving = servingFor(saved, state.servingLabel).label;
        state = state.copyWith(servingLabel: serving);
        return null;
    }
  }

  /// Deletes one of the user's foods. Returns a message to toast, or null.
  Future<String?> deleteFood(String id) async {
    final result = await ref.read(foodRepositoryProvider).deleteFood(id);
    if (!ref.mounted) {
      return null;
    }
    if (result case Failure(:final message)) {
      return message;
    }
    final foods = state.foods.where((f) => f.id != id).toList();
    state = state.copyWith(
      foods: foods,
      selectedId: state.selectedId == id
          ? foods.firstOrNull?.id
          : state.selectedId,
    );
    return null;
  }

  void _showOnTop(FoodItem food) {
    _latest++; // a search still in flight must not replace this
    _offTimer?.cancel();
    state = state.copyWith(
      foods: [food, ...state.foods.where((f) => f.id != food.id)],
      selectedId: food.id,
      servingLabel: food.servings.isEmpty
          ? state.servingLabel
          : food.servings.first.label,
    );
  }

  /// Stars at once, then saves; a failure puts the star back and returns the
  /// message to toast. Open Food Facts results are stored first.
  Future<String?> toggleFavorite(String id) async {
    final food = state.foods.where((f) => f.id == id).firstOrNull;
    if (food == null) {
      return null;
    }
    final starred = !food.favorite;
    _replace(id, food.copyWith(favorite: starred));
    final repo = ref.read(foodRepositoryProvider);
    final stored = await repo.ensureStored(food);
    final result = switch (stored) {
      Success(:final value) => await repo.setFavorite(
        value.id,
        favorite: starred,
      ),
      Failure(:final message) => Failure<Unit>(message),
    };
    if (!ref.mounted) {
      return null;
    }
    if (result case Failure(:final message)) {
      _replace(id, food);
      return message;
    }
    if (stored case Success(:final value) when value.id != id) {
      // An OFF result now has its `foods` id; keep the selection on it.
      _replace(id, value.copyWith(favorite: starred));
      if (state.selectedId == id) {
        state = state.copyWith(selectedId: value.id);
      }
    }
    return null;
  }

  void _replace(String id, FoodItem food) {
    state = state.copyWith(
      foods: [
        for (final f in state.foods)
          if (f.id == id) food else f,
      ],
    );
  }

  /// Open Food Facts results are saved into `foods` before logging.
  Future<Result<FoodItem>> ensureStored(FoodItem food) =>
      ref.read(foodRepositoryProvider).ensureStored(food);

  Future<void> _search(String query, FoodTab tab) async {
    final request = ++_latest;
    _offTimer?.cancel();
    final result = await ref
        .read(foodRepositoryProvider)
        .search(query: query, tab: tab);
    // Sheet closed, or a newer keystroke already started another search.
    if (!ref.mounted || request != _latest) {
      return;
    }
    state = switch (result) {
      Success(:final value) => state.copyWith(
        foods: value,
        selectedId: _keepSelection(value),
        error: null,
      ),
      Failure(:final message) => state.copyWith(error: message),
    };
    if (result case Success(:final value)
        when tab == FoodTab.all &&
            value.length < 5 &&
            query.trim().length >= 3) {
      _offTimer = Timer(offDelay, () => unawaited(_addOff(query, request)));
    }
  }

  /// Appends packaged products under our own results (fewer than 5 hits).
  Future<void> _addOff(String query, int request) async {
    final result = await ref
        .read(foodRepositoryProvider)
        .searchOpenFoodFacts(query);
    if (!ref.mounted || request != _latest) {
      return;
    }
    switch (result) {
      case Success(:final value):
        final known = {
          for (final food in state.foods)
            if (food.barcode != null) food.barcode,
        };
        final extra = [
          for (final food in value)
            if (!known.contains(food.barcode)) food,
        ];
        final foods = [...state.foods, ...extra];
        state = state.copyWith(foods: foods, selectedId: _keepSelection(foods));
      case Failure(:final message):
        // OFF is a bonus; only speak up when the user has nothing to pick.
        if (state.foods.isEmpty) {
          state = state.copyWith(error: message);
        }
    }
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
