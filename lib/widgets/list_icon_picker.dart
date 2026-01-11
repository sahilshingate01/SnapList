import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ListIconPicker extends StatelessWidget {
  final String selectedIcon;
  final ValueChanged<String> onIconSelected;

  const ListIconPicker({
    super.key,
    required this.selectedIcon,
    required this.onIconSelected,
  });

  static const List<Map<String, dynamic>> icons = [
    {'name': 'list_alt', 'icon': Icons.list_alt_rounded},
    {'name': 'shopping_cart', 'icon': Icons.shopping_cart_rounded},
    {'name': 'check_circle', 'icon': Icons.check_circle_outline_rounded},
    {'name': 'school', 'icon': Icons.school_rounded},
    {'name': 'shopping_bag', 'icon': Icons.shopping_bag_rounded},
    {'name': 'restaurant', 'icon': Icons.restaurant_rounded},
    {'name': 'fitness', 'icon': Icons.fitness_center_rounded},
    {'name': 'work', 'icon': Icons.work_rounded},
    {'name': 'home', 'icon': Icons.home_rounded},
    {'name': 'favorite', 'icon': Icons.favorite_rounded},
    {'name': 'flight', 'icon': Icons.flight_rounded},
    {'name': 'book', 'icon': Icons.book_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: icons.map((iconData) {
        final isSelected = selectedIcon == iconData['name'];
        return GestureDetector(
          onTap: () => onIconSelected(iconData['name'] as String),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withAlpha(38)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: 2,
              ),
            ),
            child: Icon(
              iconData['icon'] as IconData,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              size: 24,
            ),
          ),
        );
      }).toList(),
    );
  }
}
