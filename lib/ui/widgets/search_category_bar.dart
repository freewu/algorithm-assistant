import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_theme.dart';
import '../demos/algorithm_info.dart';

/// 分类筛选下拉框：包含「全部」与所有演示分类。
///
/// 与「演示」页共享，模板页复用同一组件保证视觉与交互一致。
class CategoryFilterSelect extends StatelessWidget {
  const CategoryFilterSelect({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final DemoCategory? selected;
  final ValueChanged<DemoCategory?> onSelect;

  TextStyle get _textStyle => TextStyle(
    color: AppColors.textPrimary,
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
  );

  Widget _selectedLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: _textStyle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const allValue = -1;
    final categories = DemoCategory.values;
    return DropdownButtonFormField<int>(
      initialValue: selected == null ? allValue : selected!.index,
      isDense: true,
      isExpanded: true,
      menuMaxHeight: 480,
      borderRadius: BorderRadius.circular(12),
      dropdownColor: AppColors.surfaceHigher,
      // 让后缀图标撑满筛选栏高度，使输入框与下拉框的描边上下边齐平。
      icon: SizedBox(
        width: 18,
        height: 44,
        child: Center(
          child: Icon(
            Icons.expand_more_rounded,
            size: 18,
            color: AppColors.textSecondary,
          ),
        ),
      ),
      style: _textStyle,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      ),
      items: [
        DropdownMenuItem<int>(
          value: allValue,
          child: Text(S.demosAll, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        for (final category in categories)
          DropdownMenuItem<int>(
            value: category.index,
            child: Row(
              children: [
                Icon(category.icon, size: 14, color: AppColors.textSecondary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    category.localizedLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
      ],
      selectedItemBuilder: (context) => [
        _selectedLabel(S.demosAll),
        for (final category in categories)
          _selectedLabel(category.localizedLabel),
      ],
      onChanged: (value) {
        if (value == null) return;
        onSelect(value == allValue ? null : categories[value]);
      },
    );
  }
}

/// 搜索框 + 分类下拉框：同一行展示，窄屏自动压缩下拉框宽度。
class SearchCategoryBar extends StatelessWidget {
  const SearchCategoryBar({
    super.key,
    required this.controller,
    required this.query,
    required this.hintText,
    required this.onQueryChanged,
    required this.selectedCategory,
    required this.onCategoryChanged,
    this.searchFieldKey,
    this.categoryKey,
  });

  final TextEditingController controller;
  final String query;
  final String hintText;
  final ValueChanged<String> onQueryChanged;
  final DemoCategory? selectedCategory;
  final ValueChanged<DemoCategory?> onCategoryChanged;
  final Key? searchFieldKey;
  final Key? categoryKey;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final selectWidth = constraints.maxWidth < 420 ? 126.0 : 160.0;
        return SizedBox(
          height: 44,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: TextField(
                  key: searchFieldKey,
                  controller: controller,
                  onChanged: onQueryChanged,
                  textAlignVertical: TextAlignVertical.center,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    height: 1.2,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 0,
                    ),
                    hintText: hintText,
                    hintMaxLines: 1,
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),
                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 44,
                    ),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: S.clear,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 44,
                            ),
                            icon: Icon(
                              Icons.close_rounded,
                              size: 17,
                              color: AppColors.textSecondary,
                            ),
                            onPressed: () {
                              controller.clear();
                              onQueryChanged('');
                            },
                          ),
                    suffixIconConstraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 44,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: selectWidth,
                child: CategoryFilterSelect(
                  key: categoryKey,
                  selected: selectedCategory,
                  onSelect: onCategoryChanged,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
