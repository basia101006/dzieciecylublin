// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offers_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OffersState implements DiagnosticableTreeMixin {

 bool get isLoading; List<OfferModel> get offers; String? get errorKey; bool get isMutating; String? get actionErrorKey;
/// Create a copy of OffersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OffersStateCopyWith<OffersState> get copyWith => _$OffersStateCopyWithImpl<OffersState>(this as OffersState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'OffersState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('offers', offers))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OffersState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.offers, offers)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(offers),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'OffersState(isLoading: $isLoading, offers: $offers, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class $OffersStateCopyWith<$Res>  {
  factory $OffersStateCopyWith(OffersState value, $Res Function(OffersState) _then) = _$OffersStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<OfferModel> offers, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class _$OffersStateCopyWithImpl<$Res>
    implements $OffersStateCopyWith<$Res> {
  _$OffersStateCopyWithImpl(this._self, this._then);

  final OffersState _self;
  final $Res Function(OffersState) _then;

/// Create a copy of OffersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? offers = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<OfferModel>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OffersState].
extension OffersStatePatterns on OffersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OffersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OffersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OffersState value)  $default,){
final _that = this;
switch (_that) {
case _OffersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OffersState value)?  $default,){
final _that = this;
switch (_that) {
case _OffersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<OfferModel> offers,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OffersState() when $default != null:
return $default(_that.isLoading,_that.offers,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<OfferModel> offers,  String? errorKey,  bool isMutating,  String? actionErrorKey)  $default,) {final _that = this;
switch (_that) {
case _OffersState():
return $default(_that.isLoading,_that.offers,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<OfferModel> offers,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,) {final _that = this;
switch (_that) {
case _OffersState() when $default != null:
return $default(_that.isLoading,_that.offers,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
  return null;

}
}

}

/// @nodoc


class _OffersState with DiagnosticableTreeMixin implements OffersState {
  const _OffersState({this.isLoading = true, final  List<OfferModel> offers = const <OfferModel>[], this.errorKey, this.isMutating = false, this.actionErrorKey}): _offers = offers;
  

@override@JsonKey() final  bool isLoading;
 final  List<OfferModel> _offers;
@override@JsonKey() List<OfferModel> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}

@override final  String? errorKey;
@override@JsonKey() final  bool isMutating;
@override final  String? actionErrorKey;

/// Create a copy of OffersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OffersStateCopyWith<_OffersState> get copyWith => __$OffersStateCopyWithImpl<_OffersState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'OffersState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('offers', offers))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OffersState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._offers, _offers)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_offers),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'OffersState(isLoading: $isLoading, offers: $offers, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class _$OffersStateCopyWith<$Res> implements $OffersStateCopyWith<$Res> {
  factory _$OffersStateCopyWith(_OffersState value, $Res Function(_OffersState) _then) = __$OffersStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<OfferModel> offers, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class __$OffersStateCopyWithImpl<$Res>
    implements _$OffersStateCopyWith<$Res> {
  __$OffersStateCopyWithImpl(this._self, this._then);

  final _OffersState _self;
  final $Res Function(_OffersState) _then;

/// Create a copy of OffersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? offers = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_OffersState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<OfferModel>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
