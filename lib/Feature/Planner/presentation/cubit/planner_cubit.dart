import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Planner/data/models/request_planner.dart';
import 'package:runnerapp/Feature/Planner/presentation/cubit/planner_state.dart';

import '../../../../core/Network/api_result.dart';
import '../../../Auth/data/datasources/auth_local_datasource.dart';
import '../../domain/usecases/planner_usecase.dart';

class PlannerCubit extends Cubit<PlannerState> {
  final PlannerUsecase _plannerUseCase;
  final AuthLocalDataSource _authLocalDataSource;

  PlannerCubit(this._plannerUseCase,this._authLocalDataSource) : super(const PlannerState.initial());

  bool _isLoading = false;
  bool _showCompleted = false;
  int _userId = 0; // Will be set from user session/token

  bool get showCompleted => _showCompleted;

  /// Get userId from cached login response
  int _getUserId() {
    final userId = _authLocalDataSource.getUserId();
    if (userId == null) {
      debugPrint('⚠️ Warning: UserId not found in cache, using default 0');
      return 0;
    }
    debugPrint('✅ Found UserId from cache: $userId');
    return userId;
  }

  /// Toggle show completed plans
  void toggleShowCompleted() {
    _showCompleted = !_showCompleted;
    refresh();
  }

  /// Set user ID (call this from login or token)
  void setUserId(int userId) {
    _userId = userId;
  }

  /// First load / Refresh
  Future<void> refresh() async {
    if (_isLoading) return; // Prevent multiple simultaneous calls

    _isLoading = true;
    emit(const PlannerState.loading());

    debugPrint(
      '📤 Fetching planners: showCompleted=$_showCompleted, userId=$_userId',
    );

    final request = PlannerRequest(
      showCompletedForms: _showCompleted,
      userId: _getUserId(),
    );

    final result = await _plannerUseCase.call(request);

    result.map(
      success: (success) {
        final response = success.data;

        debugPrint('✅ Planners fetched: ${response.data.list.length} items');
        // Don't print full response as it contains huge data
        // debugPrint('Response: ${response.toJson()}');

        emit(PlannerState.getPlanner(response));
      },
      failure: (failure) {
        debugPrint(
          '❌ Failed to fetch planners: ${failure.errorHandler.error.message}',
        );
        emit(PlannerState.error(failure.errorHandler.error.message));
      },
    );

    _isLoading = false;
  }
}
