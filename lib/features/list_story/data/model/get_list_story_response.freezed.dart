// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_list_story_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetListStoryResponse {

 bool get error; String get message; List<StoryModel> get listStory;
/// Create a copy of GetListStoryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetListStoryResponseCopyWith<GetListStoryResponse> get copyWith => _$GetListStoryResponseCopyWithImpl<GetListStoryResponse>(this as GetListStoryResponse, _$identity);

  /// Serializes this GetListStoryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetListStoryResponse&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.listStory, listStory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,message,const DeepCollectionEquality().hash(listStory));

@override
String toString() {
  return 'GetListStoryResponse(error: $error, message: $message, listStory: $listStory)';
}


}

/// @nodoc
abstract mixin class $GetListStoryResponseCopyWith<$Res>  {
  factory $GetListStoryResponseCopyWith(GetListStoryResponse value, $Res Function(GetListStoryResponse) _then) = _$GetListStoryResponseCopyWithImpl;
@useResult
$Res call({
 bool error, String message, List<StoryModel> listStory
});




}
/// @nodoc
class _$GetListStoryResponseCopyWithImpl<$Res>
    implements $GetListStoryResponseCopyWith<$Res> {
  _$GetListStoryResponseCopyWithImpl(this._self, this._then);

  final GetListStoryResponse _self;
  final $Res Function(GetListStoryResponse) _then;

/// Create a copy of GetListStoryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? error = null,Object? message = null,Object? listStory = null,}) {
  return _then(_self.copyWith(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,listStory: null == listStory ? _self.listStory : listStory // ignore: cast_nullable_to_non_nullable
as List<StoryModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [GetListStoryResponse].
extension GetListStoryResponsePatterns on GetListStoryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetListStoryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetListStoryResponse() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetListStoryResponse value)  $default,){
final _that = this;
switch (_that) {
case _GetListStoryResponse():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetListStoryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GetListStoryResponse() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool error,  String message,  List<StoryModel> listStory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetListStoryResponse() when $default != null:
return $default(_that.error,_that.message,_that.listStory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool error,  String message,  List<StoryModel> listStory)  $default,) {final _that = this;
switch (_that) {
case _GetListStoryResponse():
return $default(_that.error,_that.message,_that.listStory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool error,  String message,  List<StoryModel> listStory)?  $default,) {final _that = this;
switch (_that) {
case _GetListStoryResponse() when $default != null:
return $default(_that.error,_that.message,_that.listStory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetListStoryResponse implements GetListStoryResponse {
  const _GetListStoryResponse({required this.error, required this.message, required final  List<StoryModel> listStory}): _listStory = listStory;
  factory _GetListStoryResponse.fromJson(Map<String, dynamic> json) => _$GetListStoryResponseFromJson(json);

@override final  bool error;
@override final  String message;
 final  List<StoryModel> _listStory;
@override List<StoryModel> get listStory {
  if (_listStory is EqualUnmodifiableListView) return _listStory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listStory);
}


/// Create a copy of GetListStoryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetListStoryResponseCopyWith<_GetListStoryResponse> get copyWith => __$GetListStoryResponseCopyWithImpl<_GetListStoryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetListStoryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetListStoryResponse&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._listStory, _listStory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,message,const DeepCollectionEquality().hash(_listStory));

@override
String toString() {
  return 'GetListStoryResponse(error: $error, message: $message, listStory: $listStory)';
}


}

/// @nodoc
abstract mixin class _$GetListStoryResponseCopyWith<$Res> implements $GetListStoryResponseCopyWith<$Res> {
  factory _$GetListStoryResponseCopyWith(_GetListStoryResponse value, $Res Function(_GetListStoryResponse) _then) = __$GetListStoryResponseCopyWithImpl;
@override @useResult
$Res call({
 bool error, String message, List<StoryModel> listStory
});




}
/// @nodoc
class __$GetListStoryResponseCopyWithImpl<$Res>
    implements _$GetListStoryResponseCopyWith<$Res> {
  __$GetListStoryResponseCopyWithImpl(this._self, this._then);

  final _GetListStoryResponse _self;
  final $Res Function(_GetListStoryResponse) _then;

/// Create a copy of GetListStoryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? message = null,Object? listStory = null,}) {
  return _then(_GetListStoryResponse(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,listStory: null == listStory ? _self._listStory : listStory // ignore: cast_nullable_to_non_nullable
as List<StoryModel>,
  ));
}


}

// dart format on
