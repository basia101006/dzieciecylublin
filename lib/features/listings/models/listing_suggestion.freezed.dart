// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_suggestion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingSuggestion {

 String get category; String get subcategory; String get description;
/// Create a copy of ListingSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingSuggestionCopyWith<ListingSuggestion> get copyWith => _$ListingSuggestionCopyWithImpl<ListingSuggestion>(this as ListingSuggestion, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingSuggestion&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,category,subcategory,description);

@override
String toString() {
  return 'ListingSuggestion(category: $category, subcategory: $subcategory, description: $description)';
}


}

/// @nodoc
abstract mixin class $ListingSuggestionCopyWith<$Res>  {
  factory $ListingSuggestionCopyWith(ListingSuggestion value, $Res Function(ListingSuggestion) _then) = _$ListingSuggestionCopyWithImpl;
@useResult
$Res call({
 String category, String subcategory, String description
});




}
/// @nodoc
class _$ListingSuggestionCopyWithImpl<$Res>
    implements $ListingSuggestionCopyWith<$Res> {
  _$ListingSuggestionCopyWithImpl(this._self, this._then);

  final ListingSuggestion _self;
  final $Res Function(ListingSuggestion) _then;

/// Create a copy of ListingSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? subcategory = null,Object? description = null,}) {
  return _then(_self.copyWith(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingSuggestion].
extension ListingSuggestionPatterns on ListingSuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingSuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _ListingSuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _ListingSuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String subcategory,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingSuggestion() when $default != null:
return $default(_that.category,_that.subcategory,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String subcategory,  String description)  $default,) {final _that = this;
switch (_that) {
case _ListingSuggestion():
return $default(_that.category,_that.subcategory,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String subcategory,  String description)?  $default,) {final _that = this;
switch (_that) {
case _ListingSuggestion() when $default != null:
return $default(_that.category,_that.subcategory,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _ListingSuggestion implements ListingSuggestion {
  const _ListingSuggestion({required this.category, this.subcategory = '', required this.description});
  

@override final  String category;
@override@JsonKey() final  String subcategory;
@override final  String description;

/// Create a copy of ListingSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingSuggestionCopyWith<_ListingSuggestion> get copyWith => __$ListingSuggestionCopyWithImpl<_ListingSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingSuggestion&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,category,subcategory,description);

@override
String toString() {
  return 'ListingSuggestion(category: $category, subcategory: $subcategory, description: $description)';
}


}

/// @nodoc
abstract mixin class _$ListingSuggestionCopyWith<$Res> implements $ListingSuggestionCopyWith<$Res> {
  factory _$ListingSuggestionCopyWith(_ListingSuggestion value, $Res Function(_ListingSuggestion) _then) = __$ListingSuggestionCopyWithImpl;
@override @useResult
$Res call({
 String category, String subcategory, String description
});




}
/// @nodoc
class __$ListingSuggestionCopyWithImpl<$Res>
    implements _$ListingSuggestionCopyWith<$Res> {
  __$ListingSuggestionCopyWithImpl(this._self, this._then);

  final _ListingSuggestion _self;
  final $Res Function(_ListingSuggestion) _then;

/// Create a copy of ListingSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? subcategory = null,Object? description = null,}) {
  return _then(_ListingSuggestion(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
