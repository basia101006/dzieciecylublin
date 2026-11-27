// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_broadcast_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminBroadcastState implements DiagnosticableTreeMixin {

 bool get isCheckingAccess; bool get hasAccess; bool get isSending; String get message; BroadcastAudience get audience; String get district; String get category; bool get success; String? get errorKey;
/// Create a copy of AdminBroadcastState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminBroadcastStateCopyWith<AdminBroadcastState> get copyWith => _$AdminBroadcastStateCopyWithImpl<AdminBroadcastState>(this as AdminBroadcastState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdminBroadcastState'))
    ..add(DiagnosticsProperty('isCheckingAccess', isCheckingAccess))..add(DiagnosticsProperty('hasAccess', hasAccess))..add(DiagnosticsProperty('isSending', isSending))..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('audience', audience))..add(DiagnosticsProperty('district', district))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('success', success))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminBroadcastState&&(identical(other.isCheckingAccess, isCheckingAccess) || other.isCheckingAccess == isCheckingAccess)&&(identical(other.hasAccess, hasAccess) || other.hasAccess == hasAccess)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.message, message) || other.message == message)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.district, district) || other.district == district)&&(identical(other.category, category) || other.category == category)&&(identical(other.success, success) || other.success == success)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isCheckingAccess,hasAccess,isSending,message,audience,district,category,success,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdminBroadcastState(isCheckingAccess: $isCheckingAccess, hasAccess: $hasAccess, isSending: $isSending, message: $message, audience: $audience, district: $district, category: $category, success: $success, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class $AdminBroadcastStateCopyWith<$Res>  {
  factory $AdminBroadcastStateCopyWith(AdminBroadcastState value, $Res Function(AdminBroadcastState) _then) = _$AdminBroadcastStateCopyWithImpl;
@useResult
$Res call({
 bool isCheckingAccess, bool hasAccess, bool isSending, String message, BroadcastAudience audience, String district, String category, bool success, String? errorKey
});




}
/// @nodoc
class _$AdminBroadcastStateCopyWithImpl<$Res>
    implements $AdminBroadcastStateCopyWith<$Res> {
  _$AdminBroadcastStateCopyWithImpl(this._self, this._then);

  final AdminBroadcastState _self;
  final $Res Function(AdminBroadcastState) _then;

/// Create a copy of AdminBroadcastState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isCheckingAccess = null,Object? hasAccess = null,Object? isSending = null,Object? message = null,Object? audience = null,Object? district = null,Object? category = null,Object? success = null,Object? errorKey = freezed,}) {
  return _then(_self.copyWith(
isCheckingAccess: null == isCheckingAccess ? _self.isCheckingAccess : isCheckingAccess // ignore: cast_nullable_to_non_nullable
as bool,hasAccess: null == hasAccess ? _self.hasAccess : hasAccess // ignore: cast_nullable_to_non_nullable
as bool,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as BroadcastAudience,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminBroadcastState].
extension AdminBroadcastStatePatterns on AdminBroadcastState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminBroadcastState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminBroadcastState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminBroadcastState value)  $default,){
final _that = this;
switch (_that) {
case _AdminBroadcastState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminBroadcastState value)?  $default,){
final _that = this;
switch (_that) {
case _AdminBroadcastState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isCheckingAccess,  bool hasAccess,  bool isSending,  String message,  BroadcastAudience audience,  String district,  String category,  bool success,  String? errorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminBroadcastState() when $default != null:
return $default(_that.isCheckingAccess,_that.hasAccess,_that.isSending,_that.message,_that.audience,_that.district,_that.category,_that.success,_that.errorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isCheckingAccess,  bool hasAccess,  bool isSending,  String message,  BroadcastAudience audience,  String district,  String category,  bool success,  String? errorKey)  $default,) {final _that = this;
switch (_that) {
case _AdminBroadcastState():
return $default(_that.isCheckingAccess,_that.hasAccess,_that.isSending,_that.message,_that.audience,_that.district,_that.category,_that.success,_that.errorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isCheckingAccess,  bool hasAccess,  bool isSending,  String message,  BroadcastAudience audience,  String district,  String category,  bool success,  String? errorKey)?  $default,) {final _that = this;
switch (_that) {
case _AdminBroadcastState() when $default != null:
return $default(_that.isCheckingAccess,_that.hasAccess,_that.isSending,_that.message,_that.audience,_that.district,_that.category,_that.success,_that.errorKey);case _:
  return null;

}
}

}

/// @nodoc


class _AdminBroadcastState with DiagnosticableTreeMixin implements AdminBroadcastState {
  const _AdminBroadcastState({this.isCheckingAccess = true, this.hasAccess = false, this.isSending = false, this.message = '', this.audience = BroadcastAudience.all, this.district = '', this.category = '', this.success = false, this.errorKey});
  

@override@JsonKey() final  bool isCheckingAccess;
@override@JsonKey() final  bool hasAccess;
@override@JsonKey() final  bool isSending;
@override@JsonKey() final  String message;
@override@JsonKey() final  BroadcastAudience audience;
@override@JsonKey() final  String district;
@override@JsonKey() final  String category;
@override@JsonKey() final  bool success;
@override final  String? errorKey;

/// Create a copy of AdminBroadcastState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminBroadcastStateCopyWith<_AdminBroadcastState> get copyWith => __$AdminBroadcastStateCopyWithImpl<_AdminBroadcastState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdminBroadcastState'))
    ..add(DiagnosticsProperty('isCheckingAccess', isCheckingAccess))..add(DiagnosticsProperty('hasAccess', hasAccess))..add(DiagnosticsProperty('isSending', isSending))..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('audience', audience))..add(DiagnosticsProperty('district', district))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('success', success))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminBroadcastState&&(identical(other.isCheckingAccess, isCheckingAccess) || other.isCheckingAccess == isCheckingAccess)&&(identical(other.hasAccess, hasAccess) || other.hasAccess == hasAccess)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.message, message) || other.message == message)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.district, district) || other.district == district)&&(identical(other.category, category) || other.category == category)&&(identical(other.success, success) || other.success == success)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isCheckingAccess,hasAccess,isSending,message,audience,district,category,success,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdminBroadcastState(isCheckingAccess: $isCheckingAccess, hasAccess: $hasAccess, isSending: $isSending, message: $message, audience: $audience, district: $district, category: $category, success: $success, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class _$AdminBroadcastStateCopyWith<$Res> implements $AdminBroadcastStateCopyWith<$Res> {
  factory _$AdminBroadcastStateCopyWith(_AdminBroadcastState value, $Res Function(_AdminBroadcastState) _then) = __$AdminBroadcastStateCopyWithImpl;
@override @useResult
$Res call({
 bool isCheckingAccess, bool hasAccess, bool isSending, String message, BroadcastAudience audience, String district, String category, bool success, String? errorKey
});




}
/// @nodoc
class __$AdminBroadcastStateCopyWithImpl<$Res>
    implements _$AdminBroadcastStateCopyWith<$Res> {
  __$AdminBroadcastStateCopyWithImpl(this._self, this._then);

  final _AdminBroadcastState _self;
  final $Res Function(_AdminBroadcastState) _then;

/// Create a copy of AdminBroadcastState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isCheckingAccess = null,Object? hasAccess = null,Object? isSending = null,Object? message = null,Object? audience = null,Object? district = null,Object? category = null,Object? success = null,Object? errorKey = freezed,}) {
  return _then(_AdminBroadcastState(
isCheckingAccess: null == isCheckingAccess ? _self.isCheckingAccess : isCheckingAccess // ignore: cast_nullable_to_non_nullable
as bool,hasAccess: null == hasAccess ? _self.hasAccess : hasAccess // ignore: cast_nullable_to_non_nullable
as bool,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as BroadcastAudience,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
