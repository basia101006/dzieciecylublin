// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingFormState implements DiagnosticableTreeMixin {

 String get title; String get description; String get district; String get phone; String get price; String get category; String get subcategory; String get condition; String get brand; List<Uint8List> get photos; List<String> get existingPhotoUrls; bool get isEditing; ListingMode get mode; bool get isGeneratingDescription; bool get isSaving; bool get isSaved; String? get errorKey;
/// Create a copy of ListingFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingFormStateCopyWith<ListingFormState> get copyWith => _$ListingFormStateCopyWithImpl<ListingFormState>(this as ListingFormState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListingFormState'))
    ..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('district', district))..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('price', price))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('subcategory', subcategory))..add(DiagnosticsProperty('condition', condition))..add(DiagnosticsProperty('brand', brand))..add(DiagnosticsProperty('photos', photos))..add(DiagnosticsProperty('existingPhotoUrls', existingPhotoUrls))..add(DiagnosticsProperty('isEditing', isEditing))..add(DiagnosticsProperty('mode', mode))..add(DiagnosticsProperty('isGeneratingDescription', isGeneratingDescription))..add(DiagnosticsProperty('isSaving', isSaving))..add(DiagnosticsProperty('isSaved', isSaved))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingFormState&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.district, district) || other.district == district)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other.photos, photos)&&const DeepCollectionEquality().equals(other.existingPhotoUrls, existingPhotoUrls)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.isGeneratingDescription, isGeneratingDescription) || other.isGeneratingDescription == isGeneratingDescription)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,title,description,district,phone,price,category,subcategory,condition,brand,const DeepCollectionEquality().hash(photos),const DeepCollectionEquality().hash(existingPhotoUrls),isEditing,mode,isGeneratingDescription,isSaving,isSaved,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListingFormState(title: $title, description: $description, district: $district, phone: $phone, price: $price, category: $category, subcategory: $subcategory, condition: $condition, brand: $brand, photos: $photos, existingPhotoUrls: $existingPhotoUrls, isEditing: $isEditing, mode: $mode, isGeneratingDescription: $isGeneratingDescription, isSaving: $isSaving, isSaved: $isSaved, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class $ListingFormStateCopyWith<$Res>  {
  factory $ListingFormStateCopyWith(ListingFormState value, $Res Function(ListingFormState) _then) = _$ListingFormStateCopyWithImpl;
@useResult
$Res call({
 String title, String description, String district, String phone, String price, String category, String subcategory, String condition, String brand, List<Uint8List> photos, List<String> existingPhotoUrls, bool isEditing, ListingMode mode, bool isGeneratingDescription, bool isSaving, bool isSaved, String? errorKey
});




}
/// @nodoc
class _$ListingFormStateCopyWithImpl<$Res>
    implements $ListingFormStateCopyWith<$Res> {
  _$ListingFormStateCopyWithImpl(this._self, this._then);

  final ListingFormState _self;
  final $Res Function(ListingFormState) _then;

/// Create a copy of ListingFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? district = null,Object? phone = null,Object? price = null,Object? category = null,Object? subcategory = null,Object? condition = null,Object? brand = null,Object? photos = null,Object? existingPhotoUrls = null,Object? isEditing = null,Object? mode = null,Object? isGeneratingDescription = null,Object? isSaving = null,Object? isSaved = null,Object? errorKey = freezed,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<Uint8List>,existingPhotoUrls: null == existingPhotoUrls ? _self.existingPhotoUrls : existingPhotoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ListingMode,isGeneratingDescription: null == isGeneratingDescription ? _self.isGeneratingDescription : isGeneratingDescription // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingFormState].
extension ListingFormStatePatterns on ListingFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingFormState value)  $default,){
final _that = this;
switch (_that) {
case _ListingFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingFormState value)?  $default,){
final _that = this;
switch (_that) {
case _ListingFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String district,  String phone,  String price,  String category,  String subcategory,  String condition,  String brand,  List<Uint8List> photos,  List<String> existingPhotoUrls,  bool isEditing,  ListingMode mode,  bool isGeneratingDescription,  bool isSaving,  bool isSaved,  String? errorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingFormState() when $default != null:
return $default(_that.title,_that.description,_that.district,_that.phone,_that.price,_that.category,_that.subcategory,_that.condition,_that.brand,_that.photos,_that.existingPhotoUrls,_that.isEditing,_that.mode,_that.isGeneratingDescription,_that.isSaving,_that.isSaved,_that.errorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String district,  String phone,  String price,  String category,  String subcategory,  String condition,  String brand,  List<Uint8List> photos,  List<String> existingPhotoUrls,  bool isEditing,  ListingMode mode,  bool isGeneratingDescription,  bool isSaving,  bool isSaved,  String? errorKey)  $default,) {final _that = this;
switch (_that) {
case _ListingFormState():
return $default(_that.title,_that.description,_that.district,_that.phone,_that.price,_that.category,_that.subcategory,_that.condition,_that.brand,_that.photos,_that.existingPhotoUrls,_that.isEditing,_that.mode,_that.isGeneratingDescription,_that.isSaving,_that.isSaved,_that.errorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String district,  String phone,  String price,  String category,  String subcategory,  String condition,  String brand,  List<Uint8List> photos,  List<String> existingPhotoUrls,  bool isEditing,  ListingMode mode,  bool isGeneratingDescription,  bool isSaving,  bool isSaved,  String? errorKey)?  $default,) {final _that = this;
switch (_that) {
case _ListingFormState() when $default != null:
return $default(_that.title,_that.description,_that.district,_that.phone,_that.price,_that.category,_that.subcategory,_that.condition,_that.brand,_that.photos,_that.existingPhotoUrls,_that.isEditing,_that.mode,_that.isGeneratingDescription,_that.isSaving,_that.isSaved,_that.errorKey);case _:
  return null;

}
}

}

/// @nodoc


class _ListingFormState with DiagnosticableTreeMixin implements ListingFormState {
  const _ListingFormState({this.title = '', this.description = '', this.district = '', this.phone = '', this.price = '', this.category = '', this.subcategory = '', this.condition = '', this.brand = '', final  List<Uint8List> photos = const <Uint8List>[], final  List<String> existingPhotoUrls = const <String>[], this.isEditing = false, this.mode = ListingMode.sell, this.isGeneratingDescription = false, this.isSaving = false, this.isSaved = false, this.errorKey}): _photos = photos,_existingPhotoUrls = existingPhotoUrls;
  

@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey() final  String district;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String price;
@override@JsonKey() final  String category;
@override@JsonKey() final  String subcategory;
@override@JsonKey() final  String condition;
@override@JsonKey() final  String brand;
 final  List<Uint8List> _photos;
@override@JsonKey() List<Uint8List> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

 final  List<String> _existingPhotoUrls;
@override@JsonKey() List<String> get existingPhotoUrls {
  if (_existingPhotoUrls is EqualUnmodifiableListView) return _existingPhotoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_existingPhotoUrls);
}

@override@JsonKey() final  bool isEditing;
@override@JsonKey() final  ListingMode mode;
@override@JsonKey() final  bool isGeneratingDescription;
@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool isSaved;
@override final  String? errorKey;

/// Create a copy of ListingFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingFormStateCopyWith<_ListingFormState> get copyWith => __$ListingFormStateCopyWithImpl<_ListingFormState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListingFormState'))
    ..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('district', district))..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('price', price))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('subcategory', subcategory))..add(DiagnosticsProperty('condition', condition))..add(DiagnosticsProperty('brand', brand))..add(DiagnosticsProperty('photos', photos))..add(DiagnosticsProperty('existingPhotoUrls', existingPhotoUrls))..add(DiagnosticsProperty('isEditing', isEditing))..add(DiagnosticsProperty('mode', mode))..add(DiagnosticsProperty('isGeneratingDescription', isGeneratingDescription))..add(DiagnosticsProperty('isSaving', isSaving))..add(DiagnosticsProperty('isSaved', isSaved))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingFormState&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.district, district) || other.district == district)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other._photos, _photos)&&const DeepCollectionEquality().equals(other._existingPhotoUrls, _existingPhotoUrls)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.isGeneratingDescription, isGeneratingDescription) || other.isGeneratingDescription == isGeneratingDescription)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,title,description,district,phone,price,category,subcategory,condition,brand,const DeepCollectionEquality().hash(_photos),const DeepCollectionEquality().hash(_existingPhotoUrls),isEditing,mode,isGeneratingDescription,isSaving,isSaved,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListingFormState(title: $title, description: $description, district: $district, phone: $phone, price: $price, category: $category, subcategory: $subcategory, condition: $condition, brand: $brand, photos: $photos, existingPhotoUrls: $existingPhotoUrls, isEditing: $isEditing, mode: $mode, isGeneratingDescription: $isGeneratingDescription, isSaving: $isSaving, isSaved: $isSaved, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class _$ListingFormStateCopyWith<$Res> implements $ListingFormStateCopyWith<$Res> {
  factory _$ListingFormStateCopyWith(_ListingFormState value, $Res Function(_ListingFormState) _then) = __$ListingFormStateCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String district, String phone, String price, String category, String subcategory, String condition, String brand, List<Uint8List> photos, List<String> existingPhotoUrls, bool isEditing, ListingMode mode, bool isGeneratingDescription, bool isSaving, bool isSaved, String? errorKey
});




}
/// @nodoc
class __$ListingFormStateCopyWithImpl<$Res>
    implements _$ListingFormStateCopyWith<$Res> {
  __$ListingFormStateCopyWithImpl(this._self, this._then);

  final _ListingFormState _self;
  final $Res Function(_ListingFormState) _then;

/// Create a copy of ListingFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? district = null,Object? phone = null,Object? price = null,Object? category = null,Object? subcategory = null,Object? condition = null,Object? brand = null,Object? photos = null,Object? existingPhotoUrls = null,Object? isEditing = null,Object? mode = null,Object? isGeneratingDescription = null,Object? isSaving = null,Object? isSaved = null,Object? errorKey = freezed,}) {
  return _then(_ListingFormState(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<Uint8List>,existingPhotoUrls: null == existingPhotoUrls ? _self._existingPhotoUrls : existingPhotoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ListingMode,isGeneratingDescription: null == isGeneratingDescription ? _self.isGeneratingDescription : isGeneratingDescription // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
