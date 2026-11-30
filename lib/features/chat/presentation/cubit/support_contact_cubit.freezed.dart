// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_contact_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SupportContactState implements DiagnosticableTreeMixin {

 bool get isOpening; String? get errorKey;
/// Create a copy of SupportContactState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportContactStateCopyWith<SupportContactState> get copyWith => _$SupportContactStateCopyWithImpl<SupportContactState>(this as SupportContactState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SupportContactState'))
    ..add(DiagnosticsProperty('isOpening', isOpening))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportContactState&&(identical(other.isOpening, isOpening) || other.isOpening == isOpening)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isOpening,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SupportContactState(isOpening: $isOpening, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class $SupportContactStateCopyWith<$Res>  {
  factory $SupportContactStateCopyWith(SupportContactState value, $Res Function(SupportContactState) _then) = _$SupportContactStateCopyWithImpl;
@useResult
$Res call({
 bool isOpening, String? errorKey
});




}
/// @nodoc
class _$SupportContactStateCopyWithImpl<$Res>
    implements $SupportContactStateCopyWith<$Res> {
  _$SupportContactStateCopyWithImpl(this._self, this._then);

  final SupportContactState _self;
  final $Res Function(SupportContactState) _then;

/// Create a copy of SupportContactState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOpening = null,Object? errorKey = freezed,}) {
  return _then(_self.copyWith(
isOpening: null == isOpening ? _self.isOpening : isOpening // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportContactState].
extension SupportContactStatePatterns on SupportContactState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportContactState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportContactState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportContactState value)  $default,){
final _that = this;
switch (_that) {
case _SupportContactState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportContactState value)?  $default,){
final _that = this;
switch (_that) {
case _SupportContactState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOpening,  String? errorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportContactState() when $default != null:
return $default(_that.isOpening,_that.errorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOpening,  String? errorKey)  $default,) {final _that = this;
switch (_that) {
case _SupportContactState():
return $default(_that.isOpening,_that.errorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOpening,  String? errorKey)?  $default,) {final _that = this;
switch (_that) {
case _SupportContactState() when $default != null:
return $default(_that.isOpening,_that.errorKey);case _:
  return null;

}
}

}

/// @nodoc


class _SupportContactState with DiagnosticableTreeMixin implements SupportContactState {
  const _SupportContactState({this.isOpening = false, this.errorKey});
  

@override@JsonKey() final  bool isOpening;
@override final  String? errorKey;

/// Create a copy of SupportContactState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportContactStateCopyWith<_SupportContactState> get copyWith => __$SupportContactStateCopyWithImpl<_SupportContactState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SupportContactState'))
    ..add(DiagnosticsProperty('isOpening', isOpening))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportContactState&&(identical(other.isOpening, isOpening) || other.isOpening == isOpening)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isOpening,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SupportContactState(isOpening: $isOpening, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class _$SupportContactStateCopyWith<$Res> implements $SupportContactStateCopyWith<$Res> {
  factory _$SupportContactStateCopyWith(_SupportContactState value, $Res Function(_SupportContactState) _then) = __$SupportContactStateCopyWithImpl;
@override @useResult
$Res call({
 bool isOpening, String? errorKey
});




}
/// @nodoc
class __$SupportContactStateCopyWithImpl<$Res>
    implements _$SupportContactStateCopyWith<$Res> {
  __$SupportContactStateCopyWithImpl(this._self, this._then);

  final _SupportContactState _self;
  final $Res Function(_SupportContactState) _then;

/// Create a copy of SupportContactState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOpening = null,Object? errorKey = freezed,}) {
  return _then(_SupportContactState(
isOpening: null == isOpening ? _self.isOpening : isOpening // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
