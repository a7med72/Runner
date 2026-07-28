import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Home/data/models/request_category.dart';
import 'package:runnerapp/Feature/Home/data/models/response_category.dart';
import 'package:runnerapp/Feature/Home/domain/usecases/category_usecase.dart';
import 'package:runnerapp/Feature/Home/presentation/cubit/category_state.dart';

import '../../../../core/Network/api_result.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryUsecase _categoryUseCase;

  CategoryCubit(this._categoryUseCase) : super(const CategoryState.initial());

  // Pagination variables
  int _currentPage = 1;
  final int _pageSize = 10;

  bool _isLoading = false;
  bool _hasMore = true;

  final List<CategoryItem> _categories = [];

  List<CategoryItem> get categories => _categories;
  bool get hasMore => _hasMore;

  /// First load / Refresh
  Future<void> refresh() async {
    _currentPage = 1;
    _hasMore = true;
    _categories.clear();

    emit(const CategoryState.loading());

    await _loadPage();
  }

  /// Load next page
  Future<void> loadMore() async {
    if (_isLoading || !_hasMore) return;

    await _loadPage();
  }

  /// Fetch page
  Future<void> _loadPage() async {
    _isLoading = true;

    final request = RequestCategory(
      pageIndex: _currentPage,
      pageSize: _pageSize,
    );

    final result = await _categoryUseCase.call(request);

    result.map(
      success: (success) {
        final response = success.data;

        _categories.addAll(response.data.list);

        _hasMore = _currentPage < response.data.pages;

        _currentPage++;

        emit(
          CategoryState.getCategory(
            CategoryResponse(
              isPassed: response.isPassed,
              message: response.message,
              data: CategoryData(
                list: List<CategoryItem>.from(_categories),
                page: response.data.page,
                pageSize: response.data.pageSize,
                total: response.data.total,
                pages: response.data.pages,
              ),
            ),
          ),
        );
      },
      failure: (failure) {
        emit(CategoryState.error(failure.errorHandler.error.message));
      },
    );

    _isLoading = false;
  }
}
