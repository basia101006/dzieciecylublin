// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_contact_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingContactState implements DiagnosticableTreeMixin {

 bool get isSending; bool get isSent; String? get errorKey;
/// Create a copy of ListingContactState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingContactStateCopyWith<ListingContactState> get copyWith => _$ListingContactStateCopyWithImpl<ListingContactState>(this as ListingContactState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListingContactState'))
    ..add(DiagnosticsProperty('isSending', isSending))..add(DiagnosticsProperty('isSent', isSent))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingContactState&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.isSent, isSent) || other.isSent == isSent)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isSending,isSent,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListingContactState(isSending: $isSending, isSent: $isSent, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class $ListingContactStateCopyWith<$Res>  {
  factory $ListingContactStateCopyWith(ListingContactState value, $Res Function(ListingContactState) _then) = _$ListingContactStateCopyWithImpl;
@useResult
$Res call({
 bool isSending, bool isSent, String? errorKey
});




}
/// @nodoc
class _$ListingContactStateCopyWithImpl<$Res>
    implements $ListingContactStateCopyWith<$Res> {
  _$ListingContactStateCopyWithImpl(this._self, this._then);

  final ListingContactState _self;
  final $Res Function(ListingContactState) _then;

/// Create a copy of ListingContactState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isSending = null,Object? isSent = null,Object? errorKey = freezed,}) {
  return _then(_self.copyWith(
isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,isSent: null == isSent ? _self.isSent : isSent // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingContactState].
extension ListingContactStatePatterns on ListingContactState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingContactState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingContactState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingContactState value)  $default,){
final _that = this;
switch (_that) {
case _ListingContactState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingContactState value)?  $default,){
final _that = this;
switch (_that) {
case _ListingContactState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isSending,  bool isSent,  String? errorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingContactState() when $default != null:
return $default(_that.isSending,_that.isSent,_that.errorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isSending,  bool isSent,  String? errorKey)  $default,) {final _that = this;
switch (_that) {
case _ListingContactState():
return $default(_that.isSending,_that.isSent,_that.errorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isSending,  bool isSent,  String? errorKey)?  $default,) {final _that = this;
switch (_that) {
case _ListingContactState() when $default != null:
return $default(_that.isSending,_that.isSent,_that.errorKey);case _:
  return null;

}
}

}

/// @nodoc


class _ListingContactState with DiagnosticableTreeMixin implements ListingContactState {
  const _ListingContactState({this.isSending = false, this.isSent = false, this.errorKey});
  

@override@JsonKey() final  bool isSending;
@override@JsonKey() final  bool isSent;
@override final  String? errorKey;

/// Create a copy of ListingContactState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingContactStateCopyWith<_ListingContactState> get copyWith => __$ListingContactStateCopyWithImpl<_ListingContactState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListingContactState'))
    ..add(DiagnosticsProperty('isSending', isSending))..add(DiagnosticsProperty('isSent', isSent))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingContactState&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.isSent, isSent) || other.isSent == isSent)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isSending,isSent,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListingContactState(isSending: $isSending, isSent: $isSent, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class _$ListingContactStateCopyWith<$Res> implements $ListingContactStateCopyWith<$Res> {
  factory _$ListingContactStateCopyWith(_ListingContactState value, $Res Function(_ListingContactState) _then) = __$ListingContactStateCopyWithImpl;
@override @useResult
$Res call({
 bool isSending, bool isSent, String? errorKey
});




}
/// @nodoc
class __$ListingContactStateCopyWithImpl<$Res>
    implements _$ListingContactStateCopyWith<$Res> {
  __$ListingContactStateCopyWithImpl(this._self, this._then);

  final _ListingContactState _self;
  final $Res Function(_ListingContactState) _then;

/// Create a copy of ListingContactState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isSending = null,Object? isSent = null,Object? errorKey = freezed,}) {
  return _then(_ListingContactState(
isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,isSent: null == isSent ? _self.isSent : isSent // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
