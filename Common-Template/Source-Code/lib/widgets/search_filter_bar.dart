import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({
    super.key,
    required this.query,
    required this.onQueryChanged,
    required this.filters,
    required this.selectedFilter,
    required this.onFilterChanged,
    this.hintText = 'Search...',
  });

  final String query;
  final ValueChanged<String> onQueryChanged;
  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          onChanged: onQueryChanged,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: const Icon(Icons.search, color: AppColors.primaryBlue),
            suffixIcon: query.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, size: 18),
                    onPressed: () => onQueryChanged(''),
                  )
                : null,
            filled: true,
            fillColor: AppColors.crispWhite,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.md),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.md),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
          ),
        ),
        if (filters.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((filter) {
                final isSelected = filter == selectedFilter;
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: AppColors.primaryBlue,
                    checkmarkColor: AppColors.crispWhite,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.crispWhite
                          : AppColors.slateInk,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => onFilterChanged(filter),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }
}
