// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingModel {

 String get id; String get title; int get pricePln; String get district; String get sellerId; ListingStatus get status; String? get reservedForName; DateTime? get createdAt; String get gender; String get color; String get size; String get category; String get subcategory; bool get isNew; bool get isWanted; String get description; String get phone; String get brand; String get condition; String get defects; String get swapFor; int get photoCount; List<String> get photoUrls; int get views; int get watchedCount;
/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingModelCopyWith<ListingModel> get copyWith => _$ListingModelCopyWithImpl<ListingModel>(this as ListingModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.pricePln, pricePln) || other.pricePln == pricePln)&&(identical(other.district, district) || other.district == district)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.reservedForName, reservedForName) || other.reservedForName == reservedForName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.color, color) || other.color == color)&&(identical(other.size, size) || other.size == size)&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.isNew, isNew) || other.isNew == isNew)&&(identical(other.isWanted, isWanted) || other.isWanted == isWanted)&&(identical(other.description, description) || other.description == description)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.defects, defects) || other.defects == defects)&&(identical(other.swapFor, swapFor) || other.swapFor == swapFor)&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&const DeepCollectionEquality().equals(other.photoUrls, photoUrls)&&(identical(other.views, views) || other.views == views)&&(identical(other.watchedCount, watchedCount) || other.watchedCount == watchedCount));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,title,pricePln,district,sellerId,status,reservedForName,createdAt,gender,color,size,category,subcategory,isNew,isWanted,description,phone,brand,condition,defects,swapFor,photoCount,const DeepCollectionEquality().hash(photoUrls),views,watchedCount]);

@override
String toString() {
  return 'ListingModel(id: $id, title: $title, pricePln: $pricePln, district: $district, sellerId: $sellerId, status: $status, reservedForName: $reservedForName, createdAt: $createdAt, gender: $gender, color: $color, size: $size, category: $category, subcategory: $subcategory, isNew: $isNew, isWanted: $isWanted, description: $description, phone: $phone, brand: $brand, condition: $condition, defects: $defects, swapFor: $swapFor, photoCount: $photoCount, photoUrls: $photoUrls, views: $views, watchedCount: $watchedCount)';
}


}

/// @nodoc
abstract mixin class $ListingModelCopyWith<$Res>  {
  factory $ListingModelCopyWith(ListingModel value, $Res Function(ListingModel) _then) = _$ListingModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, int pricePln, String district, String sellerId, ListingStatus status, String? reservedForName, DateTime? createdAt, String gender, String color, String size, String category, String subcategory, bool isNew, bool isWanted, String description, String phone, String brand, String condition, String defects, String swapFor, int photoCount, List<String> photoUrls, int views, int watchedCount
});




}
/// @nodoc
class _$ListingModelCopyWithImpl<$Res>
    implements $ListingModelCopyWith<$Res> {
  _$ListingModelCopyWithImpl(this._self, this._then);

  final ListingModel _self;
  final $Res Function(ListingModel) _then;

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? pricePln = null,Object? district = null,Object? sellerId = null,Object? status = null,Object? reservedForName = freezed,Object? createdAt = freezed,Object? gender = null,Object? color = null,Object? size = null,Object? category = null,Object? subcategory = null,Object? isNew = null,Object? isWanted = null,Object? description = null,Object? phone = null,Object? brand = null,Object? condition = null,Object? defects = null,Object? swapFor = null,Object? photoCount = null,Object? photoUrls = null,Object? views = null,Object? watchedCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,pricePln: null == pricePln ? _self.pricePln : pricePln // ignore: cast_nullable_to_non_nullable
as int,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ListingStatus,reservedForName: freezed == reservedForName ? _self.reservedForName : reservedForName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,isWanted: null == isWanted ? _self.isWanted : isWanted // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,defects: null == defects ? _self.defects : defects // ignore: cast_nullable_to_non_nullable
as String,swapFor: null == swapFor ? _self.swapFor : swapFor // ignore: cast_nullable_to_non_nullable
as String,photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,views: null == views ? _self.views : views // ignore: cast_nullable_to_non_nullable
as int,watchedCount: null == watchedCount ? _self.watchedCount : watchedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingModel].
extension ListingModelPatterns on ListingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingModel value)  $default,){
final _that = this;
switch (_that) {
case _ListingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingModel value)?  $default,){
final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int pricePln,  String district,  String sellerId,  ListingStatus status,  String? reservedForName,  DateTime? createdAt,  String gender,  String color,  String size,  String category,  String subcategory,  bool isNew,  bool isWanted,  String description,  String phone,  String brand,  String condition,  String defects,  String swapFor,  int photoCount,  List<String> photoUrls,  int views,  int watchedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
return $default(_that.id,_that.title,_that.pricePln,_that.district,_that.sellerId,_that.status,_that.reservedForName,_that.createdAt,_that.gender,_that.color,_that.size,_that.category,_that.subcategory,_that.isNew,_that.isWanted,_that.description,_that.phone,_that.brand,_that.condition,_that.defects,_that.swapFor,_that.photoCount,_that.photoUrls,_that.views,_that.watchedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int pricePln,  String district,  String sellerId,  ListingStatus status,  String? reservedForName,  DateTime? createdAt,  String gender,  String color,  String size,  String category,  String subcategory,  bool isNew,  bool isWanted,  String description,  String phone,  String brand,  String condition,  String defects,  String swapFor,  int photoCount,  List<String> photoUrls,  int views,  int watchedCount)  $default,) {final _that = this;
switch (_that) {
case _ListingModel():
return $default(_that.id,_that.title,_that.pricePln,_that.district,_that.sellerId,_that.status,_that.reservedForName,_that.createdAt,_that.gender,_that.color,_that.size,_that.category,_that.subcategory,_that.isNew,_that.isWanted,_that.description,_that.phone,_that.brand,_that.condition,_that.defects,_that.swapFor,_that.photoCount,_that.photoUrls,_that.views,_that.watchedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int pricePln,  String district,  String sellerId,  ListingStatus status,  String? reservedForName,  DateTime? createdAt,  String gender,  String color,  String size,  String category,  String subcategory,  bool isNew,  bool isWanted,  String description,  String phone,  String brand,  String condition,  String defects,  String swapFor,  int photoCount,  List<String> photoUrls,  int views,  int watchedCount)?  $default,) {final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
return $default(_that.id,_that.title,_that.pricePln,_that.district,_that.sellerId,_that.status,_that.reservedForName,_that.createdAt,_that.gender,_that.color,_that.size,_that.category,_that.subcategory,_that.isNew,_that.isWanted,_that.description,_that.phone,_that.brand,_that.condition,_that.defects,_that.swapFor,_that.photoCount,_that.photoUrls,_that.views,_that.watchedCount);case _:
  return null;

}
}

}

/// @nodoc


class _ListingModel extends ListingModel {
  const _ListingModel({required this.id, required this.title, required this.pricePln, required this.district, this.sellerId = '', this.status = ListingStatus.active, this.reservedForName, this.createdAt, this.gender = '', this.color = '', this.size = '', this.category = '', this.subcategory = '', this.isNew = false, this.isWanted = false, this.description = '', this.phone = '', this.brand = '', this.condition = '', this.defects = '', this.swapFor = '', this.photoCount = 0, final  List<String> photoUrls = const <String>[], this.views = 0, this.watchedCount = 0}): _photoUrls = photoUrls,super._();
  

@override final  String id;
@override final  String title;
@override final  int pricePln;
@override final  String district;
@override@JsonKey() final  String sellerId;
@override@JsonKey() final  ListingStatus status;
@override final  String? reservedForName;
@override final  DateTime? createdAt;
@override@JsonKey() final  String gender;
@override@JsonKey() final  String color;
@override@JsonKey() final  String size;
@override@JsonKey() final  String category;
@override@JsonKey() final  String subcategory;
@override@JsonKey() final  bool isNew;
@override@JsonKey() final  bool isWanted;
@override@JsonKey() final  String description;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String brand;
@override@JsonKey() final  String condition;
@override@JsonKey() final  String defects;
@override@JsonKey() final  String swapFor;
@override@JsonKey() final  int photoCount;
 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}

@override@JsonKey() final  int views;
@override@JsonKey() final  int watchedCount;

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingModelCopyWith<_ListingModel> get copyWith => __$ListingModelCopyWithImpl<_ListingModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.pricePln, pricePln) || other.pricePln == pricePln)&&(identical(other.district, district) || other.district == district)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.reservedForName, reservedForName) || other.reservedForName == reservedForName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.color, color) || other.color == color)&&(identical(other.size, size) || other.size == size)&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.isNew, isNew) || other.isNew == isNew)&&(identical(other.isWanted, isWanted) || other.isWanted == isWanted)&&(identical(other.description, description) || other.description == description)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.defects, defects) || other.defects == defects)&&(identical(other.swapFor, swapFor) || other.swapFor == swapFor)&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&const DeepCollectionEquality().equals(other._photoUrls, _photoUrls)&&(identical(other.views, views) || other.views == views)&&(identical(other.watchedCount, watchedCount) || other.watchedCount == watchedCount));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,title,pricePln,district,sellerId,status,reservedForName,createdAt,gender,color,size,category,subcategory,isNew,isWanted,description,phone,brand,condition,defects,swapFor,photoCount,const DeepCollectionEquality().hash(_photoUrls),views,watchedCount]);

@override
String toString() {
  return 'ListingModel(id: $id, title: $title, pricePln: $pricePln, district: $district, sellerId: $sellerId, status: $status, reservedForName: $reservedForName, createdAt: $createdAt, gender: $gender, color: $color, size: $size, category: $category, subcategory: $subcategory, isNew: $isNew, isWanted: $isWanted, description: $description, phone: $phone, brand: $brand, condition: $condition, defects: $defects, swapFor: $swapFor, photoCount: $photoCount, photoUrls: $photoUrls, views: $views, watchedCount: $watchedCount)';
}


}

/// @nodoc
abstract mixin class _$ListingModelCopyWith<$Res> implements $ListingModelCopyWith<$Res> {
  factory _$ListingModelCopyWith(_ListingModel value, $Res Function(_ListingModel) _then) = __$ListingModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int pricePln, String district, String sellerId, ListingStatus status, String? reservedForName, DateTime? createdAt, String gender, String color, String size, String category, String subcategory, bool isNew, bool isWanted, String description, String phone, String brand, String condition, String defects, String swapFor, int photoCount, List<String> photoUrls, int views, int watchedCount
});




}
/// @nodoc
class __$ListingModelCopyWithImpl<$Res>
    implements _$ListingModelCopyWith<$Res> {
  __$ListingModelCopyWithImpl(this._self, this._then);

  final _ListingModel _self;
  final $Res Function(_ListingModel) _then;

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? pricePln = null,Object? district = null,Object? sellerId = null,Object? status = null,Object? reservedForName = freezed,Object? createdAt = freezed,Object? gender = null,Object? color = null,Object? size = null,Object? category = null,Object? subcategory = null,Object? isNew = null,Object? isWanted = null,Object? description = null,Object? phone = null,Object? brand = null,Object? condition = null,Object? defects = null,Object? swapFor = null,Object? photoCount = null,Object? photoUrls = null,Object? views = null,Object? watchedCount = null,}) {
  return _then(_ListingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,pricePln: null == pricePln ? _self.pricePln : pricePln // ignore: cast_nullable_to_non_nullable
as int,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ListingStatus,reservedForName: freezed == reservedForName ? _self.reservedForName : reservedForName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,isWanted: null == isWanted ? _self.isWanted : isWanted // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,defects: null == defects ? _self.defects : defects // ignore: cast_nullable_to_non_nullable
as String,swapFor: null == swapFor ? _self.swapFor : swapFor // ignore: cast_nullable_to_non_nullable
as String,photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,views: null == views ? _self.views : views // ignore: cast_nullable_to_non_nullable
as int,watchedCount: null == watchedCount ? _self.watchedCount : watchedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
