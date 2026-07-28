import 'package:runnerapp/Feature/Collection/data/models/request_collection.dart';
import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';
import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/Feature/Collection/domain/repositories/collection_repository.dart';

class CollectionUsecase {
  final CollectionRepository _repository;
  CollectionUsecase(this._repository);

  Future<ApiResult<FormsResponse>> call(RequestCollection request) async {
    return await _repository.getCollection(request);
  }
}
