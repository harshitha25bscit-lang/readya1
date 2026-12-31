import 'package:material_ui/material_ui.dart';

import '../models/disaster_category.dart';
import '../theme/app_theme.dart';
import '../theme/responsive.dart';

class DisasterCategoryGrid extends StatelessWidget {
  const DisasterCategoryGrid({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  final DisasterType selectedType;
  final ValueChanged<DisasterCategory> onSelected;

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.gridColumns(context);
    final categories = DisasterCategory.all;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns == 1 ? 2 : columns,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
        childAspectRatio: 1.45,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = category.type == selectedType;

        return InkWell(
          borderRadius: BorderRadius.circular(AppRadii.md),
          onTap: () => onSelected(category),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primaryBlue : AppColors.crispWhite,
              borderRadius: BorderRadius.circular(AppRadii.md),
              border: Border.all(
                color: isSelected
                    ? AppColors.accentOrange
                    : AppColors.softBorder,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  category.icon,
                  color: isSelected
                      ? AppColors.accentOrange
                      : AppColors.primaryBlue,
                  size: 28,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: isSelected
                                ? AppColors.crispWhite
                                : AppColors.slateInk,
                          ),
                    ),
                    Text(
                      category.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isSelected
                                ? AppColors.softBlue
                                : AppColors.mutedSlate,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
