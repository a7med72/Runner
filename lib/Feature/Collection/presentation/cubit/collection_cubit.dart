import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/Feature/Collection/data/models/request_collection.dart';
import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';
import 'package:runnerapp/Feature/Collection/presentation/cubit/collection_state.dart';
import 'package:runnerapp/Feature/Home/data/datasources/category_local_datasource.dart';
import '../../../../core/Network/api_result.dart';
import '../../domain/usecases/collection_usecase.dart';

class CollectionCubit extends Cubit<CollectionState> {
  final CollectionUsecase _collectionUseCase;
  final AuthLocalDataSource _authLocalDataSource;

  CollectionCubit(
    this._collectionUseCase,
    CategoryLocalDataSource categoryLocalDataSource,
    this._authLocalDataSource,
  ) : super(const CollectionState.initial());

  int _currentPage = 1;
  final int _pageSize = 10;
  bool _isLoading = false;
  bool _hasMore = true;

  final List<FormItem> _forms = [];
  List<FormItem> get forms => _forms;
  bool get hasMore => _hasMore;

  Future<void> refresh({required int categoryId}) async {
    _currentPage = 1;
    _hasMore = true;
    _forms.clear();
    emit(const CollectionState.loading());
    await _loadPage(categoryId: categoryId);
  }

  Future<void> loadMore({required int categoryId}) async {
    if (_isLoading || !_hasMore) return;
    await _loadPage(categoryId: categoryId);
  }

  Future<void> _loadPage({required int categoryId} ) async {
    _isLoading = true;

   
    final userId = _authLocalDataSource.getUserId() ?? 0;

    final request = RequestCollection(
      categoryId: categoryId,
      userId: userId,
      pageIndex: _currentPage,
      pageSize: _pageSize,
    );

    final result = await _collectionUseCase.call(request);

    result.map(
      success: (success) {
        final response = success.data;
        _forms.addAll(response.data?.list ?? []);
        _hasMore = _currentPage < (response.data?.pages ?? 0);
        _currentPage++;
        emit(CollectionState.getCategory(response));
      },
      failure: (failure) {
        emit(CollectionState.error(failure.errorHandler.error.message));
      },
    );

    _isLoading = false;
  }
}
