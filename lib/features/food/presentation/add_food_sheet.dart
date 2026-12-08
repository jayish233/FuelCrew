import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/core/widgets/app_tabs.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/presentation/add_food_controller.dart';
import 'package:fuelcrew/features/food/presentation/create_food_dialog.dart';
import 'package:fuelcrew/features/food/presentation/food_result_tile.dart';
import 'package:fuelcrew/features/food/presentation/log_factory.dart';
import 'package:fuelcrew/features/food/presentation/quick_add_dialog.dart';
import 'package:fuelcrew/features/food/presentation/repeat_meal_button.dart';
import 'package:fuelcrew/features/food/presentation/serving_editor.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/features/today/presentation/today_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AddFoodSheet extends ConsumerStatefulWidget {
  const AddFoodSheet({required this.meal, super.key});

  final MealType meal;

  @override
  ConsumerState<AddFoodSheet> createState() => _AddFoodSheetState();
}

class _AddFoodSheetState extends ConsumerState<AddFoodSheet> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(addFoodControllerProvider(widget.meal));
    final notifier = ref.read(addFoodControllerProvider(widget.meal).notifier);
    ref.listen(addFoodControllerProvider(widget.meal).select((s) => s.error), (
      _,
      error,
    ) {
      if (error != null) {
        showAppToast(context, error);
      }
    });
    final today = ref.watch(todayControllerProvider);
    final previous = today.previousMeal(widget.meal);
    FoodItem? selected;
    for (final food in state.foods) {
      if (food.id == state.selectedId) {
        selected = food;
      }
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        AppSpace.s12,
        AppSpace.screen,
        AppSpace.s16,
      ),
      child: Column(
        children: [
          _Header(meal: widget.meal),
          const SizedBox(height: AppSpace.s12),
          if (previous.isNotEmpty) ...[
            RepeatMealButton(
              logs: previous,
              today: today.date,
              onPressed: () => _save(repeatLogs(previous, today.date)),
            ),
            const SizedBox(height: AppSpace.s12),
          ],
          _SearchRow(
            controller: _query,
            onChanged: notifier.setQuery,
            onScan: _scanBarcode,
            onPhoto: _scanPhoto,
            onQuickAdd: _quickAdd,
          ),
          const SizedBox(height: AppSpace.s12),
          AppTabs(
            labels: const ['All', 'Recents', 'Favorites'],
            index: state.tab.index,
            onChanged: (index) => notifier.setTab(FoodTab.values[index]),
          ),
          const SizedBox(height: AppSpace.s16),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('RESULTS', style: context.type.caption),
          ),
          const SizedBox(height: AppSpace.s8),
          Expanded(
            child: _Results(
              foods: state.foods,
              selectedId: state.selectedId,
              onSelect: notifier.selectFood,
              onStar: _toggleFavorite,
              onCreate: _createFood,
              onEdit: _editFood,
            ),
          ),
          if (selected != null) ...[
            ServingEditor(
              food: selected,
              servingLabel: state.servingLabel,
              onSelect: notifier.selectServing,
            ),
            const SizedBox(height: AppSpace.s12),
            AppButton(
              label: 'Add to ${widget.meal.label}',
              variant: AppButtonVariant.accent,
              onPressed: () => _add(selected!, state.servingLabel),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _scanBarcode() async {
    final code = await context.push<String>('/barcode');
    if (code == null || !mounted) {
      return;
    }
    final error = await ref
        .read(addFoodControllerProvider(widget.meal).notifier)
        .lookupBarcode(code);
    if (error != null && mounted) {
      showAppToast(context, error);
    }
  }

  Future<void> _createFood() async {
    final form = await showDialog<FoodFormResult>(
      context: context,
      builder: (context) => CreateFoodDialog(name: _query.text.trim()),
    );
    if (form == null || !mounted) {
      return;
    }
    final error = await ref
        .read(addFoodControllerProvider(widget.meal).notifier)
        .createFood(form.food);
    if (error != null && mounted) {
      showAppToast(context, error);
    }
  }

  Future<void> _editFood(FoodItem food) async {
    final form = await showDialog<FoodFormResult>(
      context: context,
      builder: (context) => CreateFoodDialog(food: food),
    );
    if (form == null || !mounted) {
      return;
    }
    final notifier = ref.read(addFoodControllerProvider(widget.meal).notifier);
    if (form.delete && !await confirmDeleteFood(context, food.name)) {
      return;
    }
    final error = form.delete
        ? await notifier.deleteFood(food.id)
        : await notifier.updateFood(form.food);
    if (!mounted) {
      return;
    }
    showAppToast(
      context,
      error ?? (form.delete ? '${food.name} deleted' : '${food.name} saved'),
    );
  }

  Future<void> _toggleFavorite(String id) async {
    final error = await ref
        .read(addFoodControllerProvider(widget.meal).notifier)
        .toggleFavorite(id);
    if (error != null && mounted) {
      showAppToast(context, error);
    }
  }

  /// The AI scan is a full screen; close this sheet so "Log all" lands on Today.
  void _scanPhoto() {
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    unawaited(router.push('/scan?meal=${widget.meal.name}'));
  }

  Future<void> _quickAdd() async {
    final today = ref.read(todayControllerProvider);
    final log = await showDialog<FoodLog>(
      context: context,
      builder: (context) {
        return QuickAddDialog(meal: widget.meal, date: today.date);
      },
    );
    if (log == null || !mounted) {
      return;
    }
    await _save([log]);
  }

  Future<void> _add(FoodItem food, String servingLabel) async {
    final controller = addFoodControllerProvider(widget.meal);
    final scanned = ref.read(controller).scannedFoodId == food.id;
    // Open Food Facts results become `foods` rows first, for a real food_id.
    final stored = await ref.read(controller.notifier).ensureStored(food);
    if (!mounted) {
      return;
    }
    final FoodItem saved;
    switch (stored) {
      case Failure(:final message):
        showAppToast(context, message);
        return;
      case Success(:final value):
        saved = value;
    }
    final log = logFromFood(
      food: saved,
      serving: servingFor(food, servingLabel),
      meal: widget.meal,
      date: ref.read(todayControllerProvider).date,
      source: scanned ? 'barcode' : 'search',
    );
    await _save([log]);
  }

  /// Closes the sheet only once the logs are stored on the phone.
  Future<void> _save(List<FoodLog> logs) async {
    final error = await ref
        .read(todayControllerProvider.notifier)
        .addLogs(logs);
    if (!mounted) {
      return;
    }
    if (error != null) {
      showAppToast(context, error);
      return;
    }
    Navigator.of(context).pop();
    final what = logs.length == 1 ? logs.first.label : '${logs.length} items';
    showAppToast(context, '$what added to ${widget.meal.label}');
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.meal});

  final MealType meal;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text('Add to ${meal.label}', style: context.type.h1)),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel', style: context.type.body),
        ),
      ],
    );
  }
}

class _SearchRow extends StatelessWidget {
  const _SearchRow({
    required this.controller,
    required this.onChanged,
    required this.onScan,
    required this.onPhoto,
    required this.onQuickAdd,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onScan;
  final VoidCallback onPhoto;
  final VoidCallback onQuickAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppInput(
            controller: controller,
            hint: 'Search food',
            prefix: Icon(
              LucideIcons.search,
              size: AppSize.icon,
              color: context.colors.mutedForeground,
            ),
            onChanged: onChanged,
          ),
        ),
        const SizedBox(width: AppSpace.s8),
        _IconAction(icon: LucideIcons.camera, onPressed: onPhoto),
        const SizedBox(width: AppSpace.s8),
        _IconAction(icon: LucideIcons.scanBarcode, onPressed: onScan),
        const SizedBox(width: AppSpace.s8),
        _IconAction(icon: LucideIcons.zap, onPressed: onQuickAdd),
      ],
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({
    required this.foods,
    required this.selectedId,
    required this.onSelect,
    required this.onStar,
    required this.onCreate,
    required this.onEdit,
  });

  final List<FoodItem> foods;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final ValueChanged<String> onStar;
  final VoidCallback onCreate;
  final ValueChanged<FoodItem> onEdit;

  @override
  Widget build(BuildContext context) {
    // Last in the list (and alone when nothing matches): foods the database
    // will never have are typed in once, then found by search like any other.
    final create = Align(
      alignment: Alignment.centerLeft,
      child: TextButton.icon(
        onPressed: onCreate,
        icon: Icon(
          LucideIcons.plus,
          size: AppSize.icon,
          color: context.colors.accent,
        ),
        label: Text(
          'Create a food',
          style: context.type.body.copyWith(color: context.colors.accent),
        ),
      ),
    );
    if (foods.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('No foods match', style: context.type.body),
          create,
        ],
      );
    }
    return ListView(
      children: [
        for (final food in foods)
          FoodResultTile(
            food: food,
            selected: food.id == selectedId,
            onTap: () => onSelect(food.id),
            onStar: () => onStar(food.id),
            onEdit: food.mine ? () => onEdit(food) : null,
          ),
        create,
      ],
    );
  }
}

class _IconAction extends StatelessWidget {
  const _IconAction({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Ink(
        width: AppSize.touch,
        height: AppSize.touch,
        decoration: BoxDecoration(
          color: colors.muted,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: colors.border),
        ),
        child: Icon(icon, size: AppSize.icon, color: colors.foreground),
      ),
    );
  }
}
