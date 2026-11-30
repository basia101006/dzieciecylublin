// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfferModel {

 String get id; String get wantedListingId; String get buyerId; String get sellerId; String get title; String get description; int get pricePln; String get district; String get category; String get subcategory; String get condition; String get brand; String get defects; String get swapFor; String get phone; List<String> get photoUrls; OfferStatus get status; DateTime? get createdAt; DateTime? get decidedAt;
/// Create a copy of OfferModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferModelCopyWith<OfferModel> get copyWith => _$OfferModelCopyWithImpl<OfferModel>(this as OfferModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferModel&&(identical(other.id, id) || other.id == id)&&(identical(other.wantedListingId, wantedListingId) || other.wantedListingId == wantedListingId)&&(identical(other.buyerId, buyerId) || other.buyerId == buyerId)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.pricePln, pricePln) || other.pricePln == pricePln)&&(identical(other.district, district) || other.district == district)&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.defects, defects) || other.defects == defects)&&(identical(other.swapFor, swapFor) || other.swapFor == swapFor)&&(identical(other.phone, phone) || other.phone == phone)&&const DeepCollectionEquality().equals(other.photoUrls, photoUrls)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,wantedListingId,buyerId,sellerId,title,description,pricePln,district,category,subcategory,condition,brand,defects,swapFor,phone,const DeepCollectionEquality().hash(photoUrls),status,createdAt,decidedAt]);

@override
String toString() {
  return 'OfferModel(id: $id, wantedListingId: $wantedListingId, buyerId: $buyerId, sellerId: $sellerId, title: $title, description: $description, pricePln: $pricePln, district: $district, category: $category, subcategory: $subcategory, condition: $condition, brand: $brand, defects: $defects, swapFor: $swapFor, phone: $phone, photoUrls: $photoUrls, status: $status, createdAt: $createdAt, decidedAt: $decidedAt)';
}


}

/// @nodoc
abstract mixin class $OfferModelCopyWith<$Res>  {
  factory $OfferModelCopyWith(OfferModel value, $Res Function(OfferModel) _then) = _$OfferModelCopyWithImpl;
@useResult
$Res call({
 String id, String wantedListingId, String buyerId, String sellerId, String title, String description, int pricePln, String district, String category, String subcategory, String condition, String brand, String defects, String swapFor, String phone, List<String> photoUrls, OfferStatus status, DateTime? createdAt, DateTime? decidedAt
});




}
/// @nodoc
class _$OfferModelCopyWithImpl<$Res>
    implements $OfferModelCopyWith<$Res> {
  _$OfferModelCopyWithImpl(this._self, this._then);

  final OfferModel _self;
  final $Res Function(OfferModel) _then;

/// Create a copy of OfferModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? wantedListingId = null,Object? buyerId = null,Object? sellerId = null,Object? title = null,Object? description = null,Object? pricePln = null,Object? district = null,Object? category = null,Object? subcategory = null,Object? condition = null,Object? brand = null,Object? defects = null,Object? swapFor = null,Object? phone = null,Object? photoUrls = null,Object? status = null,Object? createdAt = freezed,Object? decidedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wantedListingId: null == wantedListingId ? _self.wantedListingId : wantedListingId // ignore: cast_nullable_to_non_nullable
as String,buyerId: null == buyerId ? _self.buyerId : buyerId // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,pricePln: null == pricePln ? _self.pricePln : pricePln // ignore: cast_nullable_to_non_nullable
as int,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,defects: null == defects ? _self.defects : defects // ignore: cast_nullable_to_non_nullable
as String,swapFor: null == swapFor ? _self.swapFor : swapFor // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OfferStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OfferModel].
extension OfferModelPatterns on OfferModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferModel value)  $default,){
final _that = this;
switch (_that) {
case _OfferModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferModel value)?  $default,){
final _that = this;
switch (_that) {
case _OfferModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String wantedListingId,  String buyerId,  String sellerId,  String title,  String description,  int pricePln,  String district,  String category,  String subcategory,  String condition,  String brand,  String defects,  String swapFor,  String phone,  List<String> photoUrls,  OfferStatus status,  DateTime? createdAt,  DateTime? decidedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferModel() when $default != null:
return $default(_that.id,_that.wantedListingId,_that.buyerId,_that.sellerId,_that.title,_that.description,_that.pricePln,_that.district,_that.category,_that.subcategory,_that.condition,_that.brand,_that.defects,_that.swapFor,_that.phone,_that.photoUrls,_that.status,_that.createdAt,_that.decidedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String wantedListingId,  String buyerId,  String sellerId,  String title,  String description,  int pricePln,  String district,  String category,  String subcategory,  String condition,  String brand,  String defects,  String swapFor,  String phone,  List<String> photoUrls,  OfferStatus status,  DateTime? createdAt,  DateTime? decidedAt)  $default,) {final _that = this;
switch (_that) {
case _OfferModel():
return $default(_that.id,_that.wantedListingId,_that.buyerId,_that.sellerId,_that.title,_that.description,_that.pricePln,_that.district,_that.category,_that.subcategory,_that.condition,_that.brand,_that.defects,_that.swapFor,_that.phone,_that.photoUrls,_that.status,_that.createdAt,_that.decidedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String wantedListingId,  String buyerId,  String sellerId,  String title,  String description,  int pricePln,  String district,  String category,  String subcategory,  String condition,  String brand,  String defects,  String swapFor,  String phone,  List<String> photoUrls,  OfferStatus status,  DateTime? createdAt,  DateTime? decidedAt)?  $default,) {final _that = this;
switch (_that) {
case _OfferModel() when $default != null:
return $default(_that.id,_that.wantedListingId,_that.buyerId,_that.sellerId,_that.title,_that.description,_that.pricePln,_that.district,_that.category,_that.subcategory,_that.condition,_that.brand,_that.defects,_that.swapFor,_that.phone,_that.photoUrls,_that.status,_that.createdAt,_that.decidedAt);case _:
  return null;

}
}

}

/// @nodoc


class _OfferModel implements OfferModel {
  const _OfferModel({required this.id, this.wantedListingId = '', this.buyerId = '', this.sellerId = '', this.title = '', this.description = '', this.pricePln = 0, this.district = '', this.category = '', this.subcategory = '', this.condition = '', this.brand = '', this.defects = '', this.swapFor = '', this.phone = '', final  List<String> photoUrls = const <String>[], this.status = OfferStatus.pending, this.createdAt, this.decidedAt}): _photoUrls = photoUrls;
  

@override final  String id;
@override@JsonKey() final  String wantedListingId;
@override@JsonKey() final  String buyerId;
@override@JsonKey() final  String sellerId;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey() final  int pricePln;
@override@JsonKey() final  String district;
@override@JsonKey() final  String category;
@override@JsonKey() final  String subcategory;
@override@JsonKey() final  String condition;
@override@JsonKey() final  String brand;
@override@JsonKey() final  String defects;
@override@JsonKey() final  String swapFor;
@override@JsonKey() final  String phone;
 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}

@override@JsonKey() final  OfferStatus status;
@override final  DateTime? createdAt;
@override final  DateTime? decidedAt;

/// Create a copy of OfferModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferModelCopyWith<_OfferModel> get copyWith => __$OfferModelCopyWithImpl<_OfferModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferModel&&(identical(other.id, id) || other.id == id)&&(identical(other.wantedListingId, wantedListingId) || other.wantedListingId == wantedListingId)&&(identical(other.buyerId, buyerId) || other.buyerId == buyerId)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.pricePln, pricePln) || other.pricePln == pricePln)&&(identical(other.district, district) || other.district == district)&&(identical(other.category, category) || other.category == category)&&(identical(other.subcategory, subcategory) || other.subcategory == subcategory)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.defects, defects) || other.defects == defects)&&(identical(other.swapFor, swapFor) || other.swapFor == swapFor)&&(identical(other.phone, phone) || other.phone == phone)&&const DeepCollectionEquality().equals(other._photoUrls, _photoUrls)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,wantedListingId,buyerId,sellerId,title,description,pricePln,district,category,subcategory,condition,brand,defects,swapFor,phone,const DeepCollectionEquality().hash(_photoUrls),status,createdAt,decidedAt]);

@override
String toString() {
  return 'OfferModel(id: $id, wantedListingId: $wantedListingId, buyerId: $buyerId, sellerId: $sellerId, title: $title, description: $description, pricePln: $pricePln, district: $district, category: $category, subcategory: $subcategory, condition: $condition, brand: $brand, defects: $defects, swapFor: $swapFor, phone: $phone, photoUrls: $photoUrls, status: $status, createdAt: $createdAt, decidedAt: $decidedAt)';
}


}

/// @nodoc
abstract mixin class _$OfferModelCopyWith<$Res> implements $OfferModelCopyWith<$Res> {
  factory _$OfferModelCopyWith(_OfferModel value, $Res Function(_OfferModel) _then) = __$OfferModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String wantedListingId, String buyerId, String sellerId, String title, String description, int pricePln, String district, String category, String subcategory, String condition, String brand, String defects, String swapFor, String phone, List<String> photoUrls, OfferStatus status, DateTime? createdAt, DateTime? decidedAt
});




}
/// @nodoc
class __$OfferModelCopyWithImpl<$Res>
    implements _$OfferModelCopyWith<$Res> {
  __$OfferModelCopyWithImpl(this._self, this._then);

  final _OfferModel _self;
  final $Res Function(_OfferModel) _then;

/// Create a copy of OfferModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? wantedListingId = null,Object? buyerId = null,Object? sellerId = null,Object? title = null,Object? description = null,Object? pricePln = null,Object? district = null,Object? category = null,Object? subcategory = null,Object? condition = null,Object? brand = null,Object? defects = null,Object? swapFor = null,Object? phone = null,Object? photoUrls = null,Object? status = null,Object? createdAt = freezed,Object? decidedAt = freezed,}) {
  return _then(_OfferModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wantedListingId: null == wantedListingId ? _self.wantedListingId : wantedListingId // ignore: cast_nullable_to_non_nullable
as String,buyerId: null == buyerId ? _self.buyerId : buyerId // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,pricePln: null == pricePln ? _self.pricePln : pricePln // ignore: cast_nullable_to_non_nullable
as int,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subcategory: null == subcategory ? _self.subcategory : subcategory // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,defects: null == defects ? _self.defects : defects // ignore: cast_nullable_to_non_nullable
as String,swapFor: null == swapFor ? _self.swapFor : swapFor // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OfferStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
