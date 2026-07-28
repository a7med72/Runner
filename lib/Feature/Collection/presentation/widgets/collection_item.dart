import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';
import 'package:runnerapp/Feature/Collection/presentation/cubit/collection_cubit.dart';
import 'package:runnerapp/Feature/Collection/presentation/cubit/collection_state.dart';
import 'package:runnerapp/core/Routing/extension_router.dart';
import 'package:runnerapp/core/Routing/routres.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';

import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Widget/card_customer.dart';

class CollectionsItem extends StatefulWidget {
  final int categoryId;
  const CollectionsItem({super.key, required this.categoryId});

  @override
  State<CollectionsItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CollectionsItem> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<CollectionCubit>().refresh(categoryId: widget.categoryId);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 150) {
        context.read<CollectionCubit>().loadMore(categoryId: widget.categoryId);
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
    return BlocConsumer<CollectionCubit, CollectionState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          loading: (_) {},
          getCategory: (success) {
            debugPrint('✅ Forms loaded: ${success.response.data?.list.length}');
          },
          error: (error) {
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
            final forms = success.response.data?.list ?? [];

            if (forms.isEmpty) {
              return Center(child: Text(context.tr('no_categories_found')));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(5),
                    itemCount: forms.length,
                    itemBuilder: (context, index) {
                      return _buildFormCard(forms[index]);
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
                  onPressed: () => context.read<CollectionCubit>().refresh(
                    categoryId: widget.categoryId,
                  ),
                  child: Text(context.tr('Retry')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFormCard(FormItem form) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routre.checklistRecords,
          arguments: {
            'formId': form.formId ?? 0,
            'title': form.formTitle ?? '',
          },
        );
      },
      child: CardCustomer(
        child: Row(
          children: [
            10.vw,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    form.formTitle ?? '',
                    style: TextStyles.bodyRegularLarg.copyWith(
                      color: context.extraColors.text,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
