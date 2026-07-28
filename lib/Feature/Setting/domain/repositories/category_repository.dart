import 'package:runnerapp/Feature/Home/data/models/response_category.dart';
import 'package:runnerapp/core/Network/api_result.dart';

import '../../data/models/request_category.dart';

abstract class CategoryRepository {
  Future<ApiResult<CategoryResponse>> getCategory(RequestCategory request);
}
