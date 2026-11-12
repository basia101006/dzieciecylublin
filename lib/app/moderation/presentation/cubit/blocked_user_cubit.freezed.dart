// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blocked_user_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BlockedUserState implements DiagnosticableTreeMixin {

 bool get isLoading; bool get isBlocked; bool get isSaving; String? get errorKey;
/// Create a copy of BlockedUserState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlockedUserStateCopyWith<BlockedUserState> get copyWith => _$BlockedUserStateCopyWithImpl<BlockedUserState>(this as BlockedUserState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BlockedUserState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isBlocked', isBlocked))..add(DiagnosticsProperty('isSaving', isSaving))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlockedUserState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isBlocked,isSaving,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BlockedUserState(isLoading: $isLoading, isBlocked: $isBlocked, isSaving: $isSaving, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class $BlockedUserStateCopyWith<$Res>  {
  factory $BlockedUserStateCopyWith(BlockedUserState value, $Res Function(BlockedUserState) _then) = _$BlockedUserStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isBlocked, bool isSaving, String? errorKey
});




}
/// @nodoc
class _$BlockedUserStateCopyWithImpl<$Res>
    implements $BlockedUserStateCopyWith<$Res> {
  _$BlockedUserStateCopyWithImpl(this._self, this._then);

  final BlockedUserState _self;
  final $Res Function(BlockedUserState) _then;

/// Create a copy of BlockedUserState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isBlocked = null,Object? isSaving = null,Object? errorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BlockedUserState].
extension BlockedUserStatePatterns on BlockedUserState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlockedUserState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlockedUserState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlockedUserState value)  $default,){
final _that = this;
switch (_that) {
case _BlockedUserState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlockedUserState value)?  $default,){
final _that = this;
switch (_that) {
case _BlockedUserState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isBlocked,  bool isSaving,  String? errorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlockedUserState() when $default != null:
return $default(_that.isLoading,_that.isBlocked,_that.isSaving,_that.errorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isBlocked,  bool isSaving,  String? errorKey)  $default,) {final _that = this;
switch (_that) {
case _BlockedUserState():
return $default(_that.isLoading,_that.isBlocked,_that.isSaving,_that.errorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isBlocked,  bool isSaving,  String? errorKey)?  $default,) {final _that = this;
switch (_that) {
case _BlockedUserState() when $default != null:
return $default(_that.isLoading,_that.isBlocked,_that.isSaving,_that.errorKey);case _:
  return null;

}
}

}

/// @nodoc


class _BlockedUserState with DiagnosticableTreeMixin implements BlockedUserState {
  const _BlockedUserState({this.isLoading = true, this.isBlocked = false, this.isSaving = false, this.errorKey});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isBlocked;
@override@JsonKey() final  bool isSaving;
@override final  String? errorKey;

/// Create a copy of BlockedUserState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlockedUserStateCopyWith<_BlockedUserState> get copyWith => __$BlockedUserStateCopyWithImpl<_BlockedUserState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BlockedUserState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isBlocked', isBlocked))..add(DiagnosticsProperty('isSaving', isSaving))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlockedUserState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isBlocked,isSaving,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BlockedUserState(isLoading: $isLoading, isBlocked: $isBlocked, isSaving: $isSaving, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class _$BlockedUserStateCopyWith<$Res> implements $BlockedUserStateCopyWith<$Res> {
  factory _$BlockedUserStateCopyWith(_BlockedUserState value, $Res Function(_BlockedUserState) _then) = __$BlockedUserStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isBlocked, bool isSaving, String? errorKey
});




}
/// @nodoc
class __$BlockedUserStateCopyWithImpl<$Res>
    implements _$BlockedUserStateCopyWith<$Res> {
  __$BlockedUserStateCopyWithImpl(this._self, this._then);

  final _BlockedUserState _self;
  final $Res Function(_BlockedUserState) _then;

/// Create a copy of BlockedUserState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isBlocked = null,Object? isSaving = null,Object? errorKey = freezed,}) {
  return _then(_BlockedUserState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
