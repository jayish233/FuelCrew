import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/features/food/presentation/show_add_food_sheet.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: navigationShell,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _LogFab(
        onPressed: () => showAddFoodSheet(context, MealType.lunch),
      ),
      bottomNavigationBar: _NavBar(
        index: navigationShell.currentIndex,
        onSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.index, required this.onSelected});

  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.background,
        border: Border(top: BorderSide(color: context.colors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _NavItem(
                icon: LucideIcons.clock,
                label: 'Today',
                selected: index == 0,
                onTap: () => onSelected(0),
              ),
              _NavItem(
                icon: LucideIcons.lineChart,
                label: 'Progress',
                selected: index == 1,
                onTap: () => onSelected(1),
              ),
              const SizedBox(width: 72),
              _NavItem(
                icon: LucideIcons.users,
                label: 'Crew',
                selected: index == 2,
                onTap: () => onSelected(2),
              ),
              _NavItem(
                icon: LucideIcons.user,
                label: 'Profile',
                selected: index == 3,
                onTap: () => onSelected(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? context.colors.foreground
        : context.colors.mutedForeground;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppSize.touch,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: AppSize.icon, color: color),
              const SizedBox(height: AppSpace.s4),
              Text(label, style: context.type.caption.copyWith(color: color)),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogFab extends StatelessWidget {
  const _LogFab({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox.square(
      dimension: 72,
      child: Stack(
        alignment: Alignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  colors.accent.withValues(alpha: 0.35),
                  colors.accent.withValues(alpha: 0),
                ],
              ),
            ),
            child: const SizedBox.expand(),
          ),
          Material(
            color: colors.accent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: SizedBox.square(
                dimension: AppSize.fab,
                child: Icon(LucideIcons.plus, color: colors.onAccent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
