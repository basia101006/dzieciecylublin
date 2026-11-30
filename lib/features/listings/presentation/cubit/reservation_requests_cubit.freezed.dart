// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_requests_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReservationRequestsState implements DiagnosticableTreeMixin {

 bool get isLoading; List<ListingReservation> get requests; String? get errorKey; bool get isMutating; String? get actionErrorKey;
/// Create a copy of ReservationRequestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationRequestsStateCopyWith<ReservationRequestsState> get copyWith => _$ReservationRequestsStateCopyWithImpl<ReservationRequestsState>(this as ReservationRequestsState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ReservationRequestsState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('requests', requests))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationRequestsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.requests, requests)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(requests),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ReservationRequestsState(isLoading: $isLoading, requests: $requests, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class $ReservationRequestsStateCopyWith<$Res>  {
  factory $ReservationRequestsStateCopyWith(ReservationRequestsState value, $Res Function(ReservationRequestsState) _then) = _$ReservationRequestsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<ListingReservation> requests, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class _$ReservationRequestsStateCopyWithImpl<$Res>
    implements $ReservationRequestsStateCopyWith<$Res> {
  _$ReservationRequestsStateCopyWithImpl(this._self, this._then);

  final ReservationRequestsState _self;
  final $Res Function(ReservationRequestsState) _then;

/// Create a copy of ReservationRequestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? requests = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<ListingReservation>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReservationRequestsState].
extension ReservationRequestsStatePatterns on ReservationRequestsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationRequestsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationRequestsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationRequestsState value)  $default,){
final _that = this;
switch (_that) {
case _ReservationRequestsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationRequestsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationRequestsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<ListingReservation> requests,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationRequestsState() when $default != null:
return $default(_that.isLoading,_that.requests,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<ListingReservation> requests,  String? errorKey,  bool isMutating,  String? actionErrorKey)  $default,) {final _that = this;
switch (_that) {
case _ReservationRequestsState():
return $default(_that.isLoading,_that.requests,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<ListingReservation> requests,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,) {final _that = this;
switch (_that) {
case _ReservationRequestsState() when $default != null:
return $default(_that.isLoading,_that.requests,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
  return null;

}
}

}

/// @nodoc


class _ReservationRequestsState with DiagnosticableTreeMixin implements ReservationRequestsState {
  const _ReservationRequestsState({this.isLoading = true, final  List<ListingReservation> requests = const <ListingReservation>[], this.errorKey, this.isMutating = false, this.actionErrorKey}): _requests = requests;
  

@override@JsonKey() final  bool isLoading;
 final  List<ListingReservation> _requests;
@override@JsonKey() List<ListingReservation> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

@override final  String? errorKey;
@override@JsonKey() final  bool isMutating;
@override final  String? actionErrorKey;

/// Create a copy of ReservationRequestsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationRequestsStateCopyWith<_ReservationRequestsState> get copyWith => __$ReservationRequestsStateCopyWithImpl<_ReservationRequestsState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ReservationRequestsState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('requests', requests))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationRequestsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._requests, _requests)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_requests),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ReservationRequestsState(isLoading: $isLoading, requests: $requests, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class _$ReservationRequestsStateCopyWith<$Res> implements $ReservationRequestsStateCopyWith<$Res> {
  factory _$ReservationRequestsStateCopyWith(_ReservationRequestsState value, $Res Function(_ReservationRequestsState) _then) = __$ReservationRequestsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<ListingReservation> requests, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class __$ReservationRequestsStateCopyWithImpl<$Res>
    implements _$ReservationRequestsStateCopyWith<$Res> {
  __$ReservationRequestsStateCopyWithImpl(this._self, this._then);

  final _ReservationRequestsState _self;
  final $Res Function(_ReservationRequestsState) _then;

/// Create a copy of ReservationRequestsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? requests = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_ReservationRequestsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<ListingReservation>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
