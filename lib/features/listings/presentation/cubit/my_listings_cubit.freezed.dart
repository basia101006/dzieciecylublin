// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_listings_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyListingsState implements DiagnosticableTreeMixin {

 bool get isLoading; List<ListingModel> get listings; String? get errorKey; bool get isMutating; String? get actionErrorKey;
/// Create a copy of MyListingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyListingsStateCopyWith<MyListingsState> get copyWith => _$MyListingsStateCopyWithImpl<MyListingsState>(this as MyListingsState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MyListingsState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('listings', listings))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyListingsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.listings, listings)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(listings),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MyListingsState(isLoading: $isLoading, listings: $listings, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class $MyListingsStateCopyWith<$Res>  {
  factory $MyListingsStateCopyWith(MyListingsState value, $Res Function(MyListingsState) _then) = _$MyListingsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<ListingModel> listings, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class _$MyListingsStateCopyWithImpl<$Res>
    implements $MyListingsStateCopyWith<$Res> {
  _$MyListingsStateCopyWithImpl(this._self, this._then);

  final MyListingsState _self;
  final $Res Function(MyListingsState) _then;

/// Create a copy of MyListingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? listings = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,listings: null == listings ? _self.listings : listings // ignore: cast_nullable_to_non_nullable
as List<ListingModel>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MyListingsState].
extension MyListingsStatePatterns on MyListingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyListingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyListingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyListingsState value)  $default,){
final _that = this;
switch (_that) {
case _MyListingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyListingsState value)?  $default,){
final _that = this;
switch (_that) {
case _MyListingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<ListingModel> listings,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyListingsState() when $default != null:
return $default(_that.isLoading,_that.listings,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<ListingModel> listings,  String? errorKey,  bool isMutating,  String? actionErrorKey)  $default,) {final _that = this;
switch (_that) {
case _MyListingsState():
return $default(_that.isLoading,_that.listings,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<ListingModel> listings,  String? errorKey,  bool isMutating,  String? actionErrorKey)?  $default,) {final _that = this;
switch (_that) {
case _MyListingsState() when $default != null:
return $default(_that.isLoading,_that.listings,_that.errorKey,_that.isMutating,_that.actionErrorKey);case _:
  return null;

}
}

}

/// @nodoc


class _MyListingsState with DiagnosticableTreeMixin implements MyListingsState {
  const _MyListingsState({this.isLoading = true, final  List<ListingModel> listings = const <ListingModel>[], this.errorKey, this.isMutating = false, this.actionErrorKey}): _listings = listings;
  

@override@JsonKey() final  bool isLoading;
 final  List<ListingModel> _listings;
@override@JsonKey() List<ListingModel> get listings {
  if (_listings is EqualUnmodifiableListView) return _listings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listings);
}

@override final  String? errorKey;
@override@JsonKey() final  bool isMutating;
@override final  String? actionErrorKey;

/// Create a copy of MyListingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyListingsStateCopyWith<_MyListingsState> get copyWith => __$MyListingsStateCopyWithImpl<_MyListingsState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MyListingsState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('listings', listings))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('isMutating', isMutating))..add(DiagnosticsProperty('actionErrorKey', actionErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyListingsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._listings, _listings)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.actionErrorKey, actionErrorKey) || other.actionErrorKey == actionErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_listings),errorKey,isMutating,actionErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MyListingsState(isLoading: $isLoading, listings: $listings, errorKey: $errorKey, isMutating: $isMutating, actionErrorKey: $actionErrorKey)';
}


}

/// @nodoc
abstract mixin class _$MyListingsStateCopyWith<$Res> implements $MyListingsStateCopyWith<$Res> {
  factory _$MyListingsStateCopyWith(_MyListingsState value, $Res Function(_MyListingsState) _then) = __$MyListingsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<ListingModel> listings, String? errorKey, bool isMutating, String? actionErrorKey
});




}
/// @nodoc
class __$MyListingsStateCopyWithImpl<$Res>
    implements _$MyListingsStateCopyWith<$Res> {
  __$MyListingsStateCopyWithImpl(this._self, this._then);

  final _MyListingsState _self;
  final $Res Function(_MyListingsState) _then;

/// Create a copy of MyListingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? listings = null,Object? errorKey = freezed,Object? isMutating = null,Object? actionErrorKey = freezed,}) {
  return _then(_MyListingsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,listings: null == listings ? _self._listings : listings // ignore: cast_nullable_to_non_nullable
as List<ListingModel>,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,actionErrorKey: freezed == actionErrorKey ? _self.actionErrorKey : actionErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
