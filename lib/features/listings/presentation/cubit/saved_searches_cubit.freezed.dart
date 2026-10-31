// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_searches_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedSearchesState implements DiagnosticableTreeMixin {

 bool get isLoading; List<SavedSearch> get searches; bool get isMutating; String? get errorKey; String? get actionErrorKey;
/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedSearchesStateCopyWith<SavedSearchesState> get copyWith => _$SavedSearchesStateCopyWithImpl<SavedSearchesState>(this as SavedSearchesState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SavedSearchesState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('searches', searches))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedSearchesState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.searches, searches)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(searches),isMutating,errorKey,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SavedSearchesState(isLoading: $isLoading, searches: $searches, isMutating: $isMutating, errorKey: $errorKey, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class $SavedSearchesStateCopyWith<$Res>  {
  factory $SavedSearchesStateCopyWith(SavedSearchesState value, $Res Function(SavedSearchesState) _then) = _$SavedSearchesStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<SavedSearch> searches, bool isMutating, String? errorKey, String? actionErrorKey
});




}
/// @nodoc
class _$SavedSearchesStateCopyWithImpl<$Res>
    implements $SavedSearchesStateCopyWith<$Res> {
  _$SavedSearchesStateCopyWithImpl(this._self, this._then);

  final SavedSearchesState _self;
  final $Res Function(SavedSearchesState) _then;

/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? searches = null,Object? isMutating = null,Object? errorKey = freezed,Object? actionErrorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,searches: null == searches ? _self.searches : searches // ignore: cast_nullable_to_non_nullable
as List<SavedSearch>,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedSearchesState].
extension SavedSearchesStatePatterns on SavedSearchesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedSearchesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedSearchesState value)  $default,){
final _that = this;
switch (_that) {
case _SavedSearchesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedSearchesState value)?  $default,){
final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<SavedSearch> searches,  bool isMutating,  String? errorKey,  String? actionErrorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
return $default(_that.isLoading,_that.searches,_that.isMutating,_that.errorKey,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<SavedSearch> searches,  bool isMutating,  String? errorKey,  String? actionErrorKey)  $default,) {final _that = this;
switch (_that) {
case _SavedSearchesState():
return $default(_that.isLoading,_that.searches,_that.isMutating,_that.errorKey,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<SavedSearch> searches,  bool isMutating,  String? errorKey,  String? actionErrorKey)?  $default,) {final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
return $default(_that.isLoading,_that.searches,_that.isMutating,_that.errorKey,_that.actionErrorKey);case _:
  return null;

}
}

}

/// @nodoc


class _SavedSearchesState with DiagnosticableTreeMixin implements SavedSearchesState {
  const _SavedSearchesState({this.isLoading = true, final  List<SavedSearch> searches = const <SavedSearch>[], this.isMutating = false, this.errorKey, this.actionErrorKey}): _searches = searches;
  

@override@JsonKey() final  bool isLoading;
 final  List<SavedSearch> _searches;
@override@JsonKey() List<SavedSearch> get searches {
  if (_searches is EqualUnmodifiableListView) return _searches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searches);
}

@override@JsonKey() final  bool isMutating;
@override final  String? errorKey;
@override final  String? actionErrorKey;

/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedSearchesStateCopyWith<_SavedSearchesState> get copyWith => __$SavedSearchesStateCopyWithImpl<_SavedSearchesState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SavedSearchesState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('searches', searches))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedSearchesState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._searches, _searches)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_searches),isMutating,errorKey,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SavedSearchesState(isLoading: $isLoading, searches: $searches, isMutating: $isMutating, errorKey: $errorKey, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class _$SavedSearchesStateCopyWith<$Res> implements $SavedSearchesStateCopyWith<$Res> {
  factory _$SavedSearchesStateCopyWith(_SavedSearchesState value, $Res Function(_SavedSearchesState) _then) = __$SavedSearchesStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<SavedSearch> searches, bool isMutating, String? errorKey, String? actionErrorKey
});




}
/// @nodoc
class __$SavedSearchesStateCopyWithImpl<$Res>
    implements _$SavedSearchesStateCopyWith<$Res> {
  __$SavedSearchesStateCopyWithImpl(this._self, this._then);

  final _SavedSearchesState _self;
  final $Res Function(_SavedSearchesState) _then;

/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? searches = null,Object? isMutating = null,Object? errorKey = freezed,Object? actionErrorKey = freezed,}) {
  return _then(_SavedSearchesState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,searches: null == searches ? _self._searches : searches // ignore: cast_nullable_to_non_nullable
as List<SavedSearch>,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
