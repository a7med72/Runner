import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';
import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/Feature/Collection/data/models/request_collection.dart';

abstract class CollectionRepository {
  Future<ApiResult<FormsResponse>> getCollection(RequestCollection request);
}
