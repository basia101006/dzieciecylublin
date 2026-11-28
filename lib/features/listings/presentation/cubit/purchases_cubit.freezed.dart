// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchases_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PurchasesState implements DiagnosticableTreeMixin {

 bool get isLoading; List<PurchaseModel> get purchases; String? get errorKey; bool get isMutating; String? get actionErrorKey;
/// Create a copy of PurchasesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchasesStateCopyWith<PurchasesState> get copyWith => _$PurchasesStateCopyWithImpl<PurchasesState>(this as PurchasesState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PurchasesState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('purchases', purchases))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchasesState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.purchases, purchases)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(purchases),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PurchasesState(isLoading: $isLoading, purchases: $purchases, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class $PurchasesStateCopyWith<$Res>  {
  factory $PurchasesStateCopyWith(PurchasesState value, $Res Function(PurchasesState) _then) = _$PurchasesStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<PurchaseModel> purchases, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class _$PurchasesStateCopyWithImpl<$Res>
    implements $PurchasesStateCopyWith<$Res> {
  _$PurchasesStateCopyWithImpl(this._self, this._then);

  final PurchasesState _self;
  final $Res Function(PurchasesState) _then;

/// Create a copy of PurchasesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? purchases = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,purchases: null == purchases ? _self.purchases : purchases // ignore: cast_nullable_to_non_nullable
as List<PurchaseModel>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchasesState].
extension PurchasesStatePatterns on PurchasesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchasesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchasesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchasesState value)  $default,){
final _that = this;
switch (_that) {
case _PurchasesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchasesState value)?  $default,){
final _that = this;
switch (_that) {
case _PurchasesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<PurchaseModel> purchases,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchasesState() when $default != null:
return $default(_that.isLoading,_that.purchases,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<PurchaseModel> purchases,  String? errorKey,  bool isMutating,  String? actionErrorKey)  $default,) {final _that = this;
switch (_that) {
case _PurchasesState():
return $default(_that.isLoading,_that.purchases,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<PurchaseModel> purchases,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,) {final _that = this;
switch (_that) {
case _PurchasesState() when $default != null:
return $default(_that.isLoading,_that.purchases,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
  return null;

}
}

}

/// @nodoc


class _PurchasesState with DiagnosticableTreeMixin implements PurchasesState {
  const _PurchasesState({this.isLoading = true, final  List<PurchaseModel> purchases = const <PurchaseModel>[], this.errorKey, this.isMutating = false, this.actionErrorKey}): _purchases = purchases;
  

@override@JsonKey() final  bool isLoading;
 final  List<PurchaseModel> _purchases;
@override@JsonKey() List<PurchaseModel> get purchases {
  if (_purchases is EqualUnmodifiableListView) return _purchases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_purchases);
}

@override final  String? errorKey;
@override@JsonKey() final  bool isMutating;
@override final  String? actionErrorKey;

/// Create a copy of PurchasesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchasesStateCopyWith<_PurchasesState> get copyWith => __$PurchasesStateCopyWithImpl<_PurchasesState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PurchasesState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('purchases', purchases))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchasesState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._purchases, _purchases)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_purchases),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PurchasesState(isLoading: $isLoading, purchases: $purchases, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class _$PurchasesStateCopyWith<$Res> implements $PurchasesStateCopyWith<$Res> {
  factory _$PurchasesStateCopyWith(_PurchasesState value, $Res Function(_PurchasesState) _then) = __$PurchasesStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<PurchaseModel> purchases, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class __$PurchasesStateCopyWithImpl<$Res>
    implements _$PurchasesStateCopyWith<$Res> {
  __$PurchasesStateCopyWithImpl(this._self, this._then);

  final _PurchasesState _self;
  final $Res Function(_PurchasesState) _then;

/// Create a copy of PurchasesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? purchases = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_PurchasesState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,purchases: null == purchases ? _self._purchases : purchases // ignore: cast_nullable_to_non_nullable
as List<PurchaseModel>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
