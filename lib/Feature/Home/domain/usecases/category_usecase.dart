import 'package:runnerapp/Feature/Home/data/models/request_category.dart';
import 'package:runnerapp/Feature/Home/data/models/response_category.dart';
import 'package:runnerapp/Feature/Home/domain/repositories/category_repository.dart';
import 'package:runnerapp/core/Network/api_result.dart';

class CategoryUsecase {
  final CategoryRepository _repository;
  CategoryUsecase(this._repository);

  Future<ApiResult<CategoryResponse>> call(RequestCategory request) async {
    return await _repository.getCategory(request);
  }
}
