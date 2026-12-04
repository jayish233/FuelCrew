import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/features/food/presentation/add_food_sheet.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

Future<void> showAddFoodSheet(BuildContext context, MealType meal) {
  final colors = context.colors;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: FractionallySizedBox(
          heightFactor: 0.92,
          child: AddFoodSheet(meal: meal),
        ),
      );
    },
  );
}
