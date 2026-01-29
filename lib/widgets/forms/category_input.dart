import 'package:flutter/material.dart';
import 'package:recheck/models/expense.dart';

class CategoryInput extends StatelessWidget {
  const CategoryInput({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });
  final ExpenseCategory selectedCategory;
  final void Function(ExpenseCategory) onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text('Kategori', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ExpenseCategory.values.map((category) {
            final isSelected = selectedCategory == category;
            return FilterChip(
              showCheckmark: false,
              label: Text(
                category.label,
                style: TextStyle(
                  color: isSelected ? Colors.white : category.color,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 13,
                ),
              ),
              avatar: Icon(
                category.icon,
                size: 18,
                color: isSelected ? Colors.white : category.color,
              ),
              backgroundColor: category.color.withAlpha(25),
              selected: isSelected,
              selectedColor: category.color,
              side: BorderSide(
                color: isSelected
                    ? category.color
                    : category.color.withAlpha(60),
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              onSelected: (_) {
                onCategoryChanged(category);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
