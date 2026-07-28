import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Home/data/models/response_category.dart';
import 'package:runnerapp/Feature/Home/presentation/cubit/category_state.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Routing/extension_router.dart';
import 'package:runnerapp/core/Routing/routres.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';

import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Widget/card_customer.dart';
import '../cubit/category_cubit.dart';

class CategorysItem extends StatefulWidget {
  const CategorysItem({super.key});

  @override
  State<CategorysItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategorysItem> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    /// Fetch categories on init
    context.read<CategoryCubit>().refresh();

    /// Add scroll listener for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 150) {
        // Load more when near bottom
        context.read<CategoryCubit>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, CategoryState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          loading: (_) {},
          getCategory: (success) {
            // Success - categories loaded
            debugPrint(
              '✅ Categories loaded: ${success.response.data.list.length}',
            );
          },
          error: (error) {
            // Session conflicts (424 status) are handled globally by SessionConflictInterceptor
            // Show error snackbar for other errors
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.message),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        return state.map(
          initial: (_) => Center(child: Text(context.tr('no_categories'))),
          loading: (_) => const Center(child: CircularProgressIndicator()),
          getCategory: (success) {
            final categories = success.response.data.list;

            if (categories.isEmpty) {
              return Center(child: Text(context.tr('no_categories_found')));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    context.tr("hello_Collector"),
                    style: TextStyles.headingBoldLarg.copyWith(
                      color: context.extraColors.text,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(5),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return _buildCategoryCard(category);
                    },
                  ),
                ),
              ],
            );
          },
          error: (error) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 30, color: Colors.red),
                8.vh,
                Text(error.message),
                8.vh,
                ElevatedButton(
                  onPressed: () {
                    context.read<CategoryCubit>().refresh();
                  },
                  child: Text(context.tr('Retry')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryCard(CategoryItem category) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routre.collection,
          arguments: {
            'categoryId': category.categoryId,
            'tittle': category.categoryName,
          },
        );
      },
      child: CardCustomer(
        child: Row(
          children: [
            // Color indicator
            Container(
              width: 4,
              height: 70,
              decoration: BoxDecoration(
                color: _parseColor(category.color),
                borderRadius: 2.radius,
              ),
            ),
            10.vw,
            // Category info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.categoryName,
                    style: TextStyles.bodyRegularLarg.copyWith(
                      color: context.extraColors.text,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow icon
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  Color _parseColor(String colorString) {
    try {
      // Remove # if present
      final hexColor = colorString.replaceAll('#', '');

      // Add FF for opacity if not present
      final fullHex = hexColor.length == 6 ? 'FF$hexColor' : hexColor;

      return Color(int.parse(fullHex, radix: 16));
    } catch (e) {
      // Return default color if parsing fails
      return context.colors.secondary;
    }
  }
}
