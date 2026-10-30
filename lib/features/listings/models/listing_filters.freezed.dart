// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingFilters {

 Set<String> get genders; Set<String> get colors; Set<String> get sizes; Set<String> get categories; Set<String> get districts; int? get priceFrom; int? get priceTo; bool get onlyNew;
/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingFiltersCopyWith<ListingFilters> get copyWith => _$ListingFiltersCopyWithImpl<ListingFilters>(this as ListingFilters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingFilters&&const DeepCollectionEquality().equals(other.genders, genders)&&const DeepCollectionEquality().equals(other.colors, colors)&&const DeepCollectionEquality().equals(other.sizes, sizes)&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.districts, districts)&&(identical(other.priceFrom, priceFrom) || other.priceFrom == priceFrom)&&(identical(other.priceTo, priceTo) || other.priceTo == priceTo)&&(identical(other.onlyNew, onlyNew) || other.onlyNew == onlyNew));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(genders),const DeepCollectionEquality().hash(colors),const DeepCollectionEquality().hash(sizes),const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(districts),priceFrom,priceTo,onlyNew);

@override
String toString() {
  return 'ListingFilters(genders: $genders, colors: $colors, sizes: $sizes, categories: $categories, districts: $districts, priceFrom: $priceFrom, priceTo: $priceTo, onlyNew: $onlyNew)';
}


}

/// @nodoc
abstract mixin class $ListingFiltersCopyWith<$Res>  {
  factory $ListingFiltersCopyWith(ListingFilters value, $Res Function(ListingFilters) _then) = _$ListingFiltersCopyWithImpl;
@useResult
$Res call({
 Set<String> genders, Set<String> colors, Set<String> sizes, Set<String> categories, Set<String> districts, int? priceFrom, int? priceTo, bool onlyNew
});




}
/// @nodoc
class _$ListingFiltersCopyWithImpl<$Res>
    implements $ListingFiltersCopyWith<$Res> {
  _$ListingFiltersCopyWithImpl(this._self, this._then);

  final ListingFilters _self;
  final $Res Function(ListingFilters) _then;

/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genders = null,Object? colors = null,Object? sizes = null,Object? categories = null,Object? districts = null,Object? priceFrom = freezed,Object? priceTo = freezed,Object? onlyNew = null,}) {
  return _then(_self.copyWith(
genders: null == genders ? _self.genders : genders // ignore: cast_nullable_to_non_nullable
as Set<String>,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as Set<String>,sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as Set<String>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as Set<String>,districts: null == districts ? _self.districts : districts // ignore: cast_nullable_to_non_nullable
as Set<String>,priceFrom: freezed == priceFrom ? _self.priceFrom : priceFrom // ignore: cast_nullable_to_non_nullable
as int?,priceTo: freezed == priceTo ? _self.priceTo : priceTo // ignore: cast_nullable_to_non_nullable
as int?,onlyNew: null == onlyNew ? _self.onlyNew : onlyNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingFilters].
extension ListingFiltersPatterns on ListingFilters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingFilters value)  $default,){
final _that = this;
switch (_that) {
case _ListingFilters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingFilters value)?  $default,){
final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<String> genders,  Set<String> colors,  Set<String> sizes,  Set<String> categories,  Set<String> districts,  int? priceFrom,  int? priceTo,  bool onlyNew)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
return $default(_that.genders,_that.colors,_that.sizes,_that.categories,_that.districts,_that.priceFrom,_that.priceTo,_that.onlyNew);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<String> genders,  Set<String> colors,  Set<String> sizes,  Set<String> categories,  Set<String> districts,  int? priceFrom,  int? priceTo,  bool onlyNew)  $default,) {final _that = this;
switch (_that) {
case _ListingFilters():
return $default(_that.genders,_that.colors,_that.sizes,_that.categories,_that.districts,_that.priceFrom,_that.priceTo,_that.onlyNew);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<String> genders,  Set<String> colors,  Set<String> sizes,  Set<String> categories,  Set<String> districts,  int? priceFrom,  int? priceTo,  bool onlyNew)?  $default,) {final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
return $default(_that.genders,_that.colors,_that.sizes,_that.categories,_that.districts,_that.priceFrom,_that.priceTo,_that.onlyNew);case _:
  return null;

}
}

}

/// @nodoc


class _ListingFilters extends ListingFilters {
  const _ListingFilters({final  Set<String> genders = const <String>{}, final  Set<String> colors = const <String>{}, final  Set<String> sizes = const <String>{}, final  Set<String> categories = const <String>{}, final  Set<String> districts = const <String>{}, this.priceFrom, this.priceTo, this.onlyNew = false}): _genders = genders,_colors = colors,_sizes = sizes,_categories = categories,_districts = districts,super._();
  

 final  Set<String> _genders;
@override@JsonKey() Set<String> get genders {
  if (_genders is EqualUnmodifiableSetView) return _genders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_genders);
}

 final  Set<String> _colors;
@override@JsonKey() Set<String> get colors {
  if (_colors is EqualUnmodifiableSetView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_colors);
}

 final  Set<String> _sizes;
@override@JsonKey() Set<String> get sizes {
  if (_sizes is EqualUnmodifiableSetView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_sizes);
}

 final  Set<String> _categories;
@override@JsonKey() Set<String> get categories {
  if (_categories is EqualUnmodifiableSetView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_categories);
}

 final  Set<String> _districts;
@override@JsonKey() Set<String> get districts {
  if (_districts is EqualUnmodifiableSetView) return _districts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_districts);
}

@override final  int? priceFrom;
@override final  int? priceTo;
@override@JsonKey() final  bool onlyNew;

/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingFiltersCopyWith<_ListingFilters> get copyWith => __$ListingFiltersCopyWithImpl<_ListingFilters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingFilters&&const DeepCollectionEquality().equals(other._genders, _genders)&&const DeepCollectionEquality().equals(other._colors, _colors)&&const DeepCollectionEquality().equals(other._sizes, _sizes)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._districts, _districts)&&(identical(other.priceFrom, priceFrom) || other.priceFrom == priceFrom)&&(identical(other.priceTo, priceTo) || other.priceTo == priceTo)&&(identical(other.onlyNew, onlyNew) || other.onlyNew == onlyNew));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_genders),const DeepCollectionEquality().hash(_colors),const DeepCollectionEquality().hash(_sizes),const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_districts),priceFrom,priceTo,onlyNew);

@override
String toString() {
  return 'ListingFilters(genders: $genders, colors: $colors, sizes: $sizes, categories: $categories, districts: $districts, priceFrom: $priceFrom, priceTo: $priceTo, onlyNew: $onlyNew)';
}


}

/// @nodoc
abstract mixin class _$ListingFiltersCopyWith<$Res> implements $ListingFiltersCopyWith<$Res> {
  factory _$ListingFiltersCopyWith(_ListingFilters value, $Res Function(_ListingFilters) _then) = __$ListingFiltersCopyWithImpl;
@override @useResult
$Res call({
 Set<String> genders, Set<String> colors, Set<String> sizes, Set<String> categories, Set<String> districts, int? priceFrom, int? priceTo, bool onlyNew
});




}
/// @nodoc
class __$ListingFiltersCopyWithImpl<$Res>
    implements _$ListingFiltersCopyWith<$Res> {
  __$ListingFiltersCopyWithImpl(this._self, this._then);

  final _ListingFilters _self;
  final $Res Function(_ListingFilters) _then;

/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genders = null,Object? colors = null,Object? sizes = null,Object? categories = null,Object? districts = null,Object? priceFrom = freezed,Object? priceTo = freezed,Object? onlyNew = null,}) {
  return _then(_ListingFilters(
genders: null == genders ? _self._genders : genders // ignore: cast_nullable_to_non_nullable
as Set<String>,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as Set<String>,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as Set<String>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Set<String>,districts: null == districts ? _self._districts : districts // ignore: cast_nullable_to_non_nullable
as Set<String>,priceFrom: freezed == priceFrom ? _self.priceFrom : priceFrom // ignore: cast_nullable_to_non_nullable
as int?,priceTo: freezed == priceTo ? _self.priceTo : priceTo // ignore: cast_nullable_to_non_nullable
as int?,onlyNew: null == onlyNew ? _self.onlyNew : onlyNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
