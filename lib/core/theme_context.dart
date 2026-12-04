import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';

extension FuelTheme on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  AppTypography get type => Theme.of(this).extension<AppTypography>()!;

  bool get motionOff => MediaQuery.disableAnimationsOf(this);
}
