// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editCheckList_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditCheckListState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditCheckListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EditCheckListState()';
}


}

/// @nodoc
class $EditCheckListStateCopyWith<$Res>  {
$EditCheckListStateCopyWith(EditCheckListState _, $Res Function(EditCheckListState) __);
}


/// Adds pattern-matching-related methods to [EditCheckListState].
extension EditCheckListStatePatterns on EditCheckListState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _GetEditCheckList value)?  getEditCheckList,TResult Function( _Error value)?  error,TResult Function( _Saving value)?  saving,TResult Function( _SaveSuccess value)?  saveSuccess,TResult Function( _SaveError value)?  saveError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _GetEditCheckList() when getEditCheckList != null:
return getEditCheckList(_that);case _Error() when error != null:
return error(_that);case _Saving() when saving != null:
return saving(_that);case _SaveSuccess() when saveSuccess != null:
return saveSuccess(_that);case _SaveError() when saveError != null:
return saveError(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _GetEditCheckList value)  getEditCheckList,required TResult Function( _Error value)  error,required TResult Function( _Saving value)  saving,required TResult Function( _SaveSuccess value)  saveSuccess,required TResult Function( _SaveError value)  saveError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _GetEditCheckList():
return getEditCheckList(_that);case _Error():
return error(_that);case _Saving():
return saving(_that);case _SaveSuccess():
return saveSuccess(_that);case _SaveError():
return saveError(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _GetEditCheckList value)?  getEditCheckList,TResult? Function( _Error value)?  error,TResult? Function( _Saving value)?  saving,TResult? Function( _SaveSuccess value)?  saveSuccess,TResult? Function( _SaveError value)?  saveError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _GetEditCheckList() when getEditCheckList != null:
return getEditCheckList(_that);case _Error() when error != null:
return error(_that);case _Saving() when saving != null:
return saving(_that);case _SaveSuccess() when saveSuccess != null:
return saveSuccess(_that);case _SaveError() when saveError != null:
return saveError(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( EditCheckListResponse response,  List<VisitTypeItem> visitTypes)?  getEditCheckList,TResult Function( String message)?  error,TResult Function()?  saving,TResult Function( String message,  int? recordId)?  saveSuccess,TResult Function( String message)?  saveError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _GetEditCheckList() when getEditCheckList != null:
return getEditCheckList(_that.response,_that.visitTypes);case _Error() when error != null:
return error(_that.message);case _Saving() when saving != null:
return saving();case _SaveSuccess() when saveSuccess != null:
return saveSuccess(_that.message,_that.recordId);case _SaveError() when saveError != null:
return saveError(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( EditCheckListResponse response,  List<VisitTypeItem> visitTypes)  getEditCheckList,required TResult Function( String message)  error,required TResult Function()  saving,required TResult Function( String message,  int? recordId)  saveSuccess,required TResult Function( String message)  saveError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _GetEditCheckList():
return getEditCheckList(_that.response,_that.visitTypes);case _Error():
return error(_that.message);case _Saving():
return saving();case _SaveSuccess():
return saveSuccess(_that.message,_that.recordId);case _SaveError():
return saveError(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( EditCheckListResponse response,  List<VisitTypeItem> visitTypes)?  getEditCheckList,TResult? Function( String message)?  error,TResult? Function()?  saving,TResult? Function( String message,  int? recordId)?  saveSuccess,TResult? Function( String message)?  saveError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _GetEditCheckList() when getEditCheckList != null:
return getEditCheckList(_that.response,_that.visitTypes);case _Error() when error != null:
return error(_that.message);case _Saving() when saving != null:
return saving();case _SaveSuccess() when saveSuccess != null:
return saveSuccess(_that.message,_that.recordId);case _SaveError() when saveError != null:
return saveError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements EditCheckListState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EditCheckListState.initial()';
}


}




/// @nodoc


class _Loading implements EditCheckListState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EditCheckListState.loading()';
}


}




/// @nodoc


class _GetEditCheckList implements EditCheckListState {
  const _GetEditCheckList(this.response, final  List<VisitTypeItem> visitTypes): _visitTypes = visitTypes;
  

 final  EditCheckListResponse response;
 final  List<VisitTypeItem> _visitTypes;
 List<VisitTypeItem> get visitTypes {
  if (_visitTypes is EqualUnmodifiableListView) return _visitTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visitTypes);
}


/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetEditCheckListCopyWith<_GetEditCheckList> get copyWith => __$GetEditCheckListCopyWithImpl<_GetEditCheckList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetEditCheckList&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other._visitTypes, _visitTypes));
}


@override
int get hashCode => Object.hash(runtimeType,response,const DeepCollectionEquality().hash(_visitTypes));

@override
String toString() {
  return 'EditCheckListState.getEditCheckList(response: $response, visitTypes: $visitTypes)';
}


}

/// @nodoc
abstract mixin class _$GetEditCheckListCopyWith<$Res> implements $EditCheckListStateCopyWith<$Res> {
  factory _$GetEditCheckListCopyWith(_GetEditCheckList value, $Res Function(_GetEditCheckList) _then) = __$GetEditCheckListCopyWithImpl;
@useResult
$Res call({
 EditCheckListResponse response, List<VisitTypeItem> visitTypes
});




}
/// @nodoc
class __$GetEditCheckListCopyWithImpl<$Res>
    implements _$GetEditCheckListCopyWith<$Res> {
  __$GetEditCheckListCopyWithImpl(this._self, this._then);

  final _GetEditCheckList _self;
  final $Res Function(_GetEditCheckList) _then;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,Object? visitTypes = null,}) {
  return _then(_GetEditCheckList(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as EditCheckListResponse,null == visitTypes ? _self._visitTypes : visitTypes // ignore: cast_nullable_to_non_nullable
as List<VisitTypeItem>,
  ));
}


}

/// @nodoc


class _Error implements EditCheckListState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EditCheckListState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $EditCheckListStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Saving implements EditCheckListState {
  const _Saving();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Saving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EditCheckListState.saving()';
}


}




/// @nodoc


class _SaveSuccess implements EditCheckListState {
  const _SaveSuccess(this.message, this.recordId);
  

 final  String message;
 final  int? recordId;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveSuccessCopyWith<_SaveSuccess> get copyWith => __$SaveSuccessCopyWithImpl<_SaveSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveSuccess&&(identical(other.message, message) || other.message == message)&&(identical(other.recordId, recordId) || other.recordId == recordId));
}


@override
int get hashCode => Object.hash(runtimeType,message,recordId);

@override
String toString() {
  return 'EditCheckListState.saveSuccess(message: $message, recordId: $recordId)';
}


}

/// @nodoc
abstract mixin class _$SaveSuccessCopyWith<$Res> implements $EditCheckListStateCopyWith<$Res> {
  factory _$SaveSuccessCopyWith(_SaveSuccess value, $Res Function(_SaveSuccess) _then) = __$SaveSuccessCopyWithImpl;
@useResult
$Res call({
 String message, int? recordId
});




}
/// @nodoc
class __$SaveSuccessCopyWithImpl<$Res>
    implements _$SaveSuccessCopyWith<$Res> {
  __$SaveSuccessCopyWithImpl(this._self, this._then);

  final _SaveSuccess _self;
  final $Res Function(_SaveSuccess) _then;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? recordId = freezed,}) {
  return _then(_SaveSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _SaveError implements EditCheckListState {
  const _SaveError(this.message);
  

 final  String message;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveErrorCopyWith<_SaveError> get copyWith => __$SaveErrorCopyWithImpl<_SaveError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EditCheckListState.saveError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SaveErrorCopyWith<$Res> implements $EditCheckListStateCopyWith<$Res> {
  factory _$SaveErrorCopyWith(_SaveError value, $Res Function(_SaveError) _then) = __$SaveErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SaveErrorCopyWithImpl<$Res>
    implements _$SaveErrorCopyWith<$Res> {
  __$SaveErrorCopyWithImpl(this._self, this._then);

  final _SaveError _self;
  final $Res Function(_SaveError) _then;

/// Create a copy of EditCheckListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SaveError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
