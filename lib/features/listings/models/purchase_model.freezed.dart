// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PurchaseModel {

 String get id; String get listingId; String get sellerId; String get title; int get pricePln; String get photoUrl; String get district; String get category; DateTime? get receivedAt; DateTime? get createdAt;
/// Create a copy of PurchaseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseModelCopyWith<PurchaseModel> get copyWith => _$PurchaseModelCopyWithImpl<PurchaseModel>(this as PurchaseModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.pricePln, pricePln) || other.pricePln == pricePln)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.district, district) || other.district == district)&&(identical(other.category, category) || other.category == category)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,listingId,sellerId,title,pricePln,photoUrl,district,category,receivedAt,createdAt);

@override
String toString() {
  return 'PurchaseModel(id: $id, listingId: $listingId, sellerId: $sellerId, title: $title, pricePln: $pricePln, photoUrl: $photoUrl, district: $district, category: $category, receivedAt: $receivedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PurchaseModelCopyWith<$Res>  {
  factory $PurchaseModelCopyWith(PurchaseModel value, $Res Function(PurchaseModel) _then) = _$PurchaseModelCopyWithImpl;
@useResult
$Res call({
 String id, String listingId, String sellerId, String title, int pricePln, String photoUrl, String district, String category, DateTime? receivedAt, DateTime? createdAt
});




}
/// @nodoc
class _$PurchaseModelCopyWithImpl<$Res>
    implements $PurchaseModelCopyWith<$Res> {
  _$PurchaseModelCopyWithImpl(this._self, this._then);

  final PurchaseModel _self;
  final $Res Function(PurchaseModel) _then;

/// Create a copy of PurchaseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? sellerId = null,Object? title = null,Object? pricePln = null,Object? photoUrl = null,Object? district = null,Object? category = null,Object? receivedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,pricePln: null == pricePln ? _self.pricePln : pricePln // ignore: cast_nullable_to_non_nullable
as int,photoUrl: null == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseModel].
extension PurchaseModelPatterns on PurchaseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseModel value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseModel value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String listingId,  String sellerId,  String title,  int pricePln,  String photoUrl,  String district,  String category,  DateTime? receivedAt,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseModel() when $default != null:
return $default(_that.id,_that.listingId,_that.sellerId,_that.title,_that.pricePln,_that.photoUrl,_that.district,_that.category,_that.receivedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String listingId,  String sellerId,  String title,  int pricePln,  String photoUrl,  String district,  String category,  DateTime? receivedAt,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PurchaseModel():
return $default(_that.id,_that.listingId,_that.sellerId,_that.title,_that.pricePln,_that.photoUrl,_that.district,_that.category,_that.receivedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String listingId,  String sellerId,  String title,  int pricePln,  String photoUrl,  String district,  String category,  DateTime? receivedAt,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseModel() when $default != null:
return $default(_that.id,_that.listingId,_that.sellerId,_that.title,_that.pricePln,_that.photoUrl,_that.district,_that.category,_that.receivedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _PurchaseModel implements PurchaseModel {
  const _PurchaseModel({required this.id, required this.listingId, this.sellerId = '', this.title = '', this.pricePln = 0, this.photoUrl = '', this.district = '', this.category = '', this.receivedAt, this.createdAt});
  

@override final  String id;
@override final  String listingId;
@override@JsonKey() final  String sellerId;
@override@JsonKey() final  String title;
@override@JsonKey() final  int pricePln;
@override@JsonKey() final  String photoUrl;
@override@JsonKey() final  String district;
@override@JsonKey() final  String category;
@override final  DateTime? receivedAt;
@override final  DateTime? createdAt;

/// Create a copy of PurchaseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseModelCopyWith<_PurchaseModel> get copyWith => __$PurchaseModelCopyWithImpl<_PurchaseModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.pricePln, pricePln) || other.pricePln == pricePln)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.district, district) || other.district == district)&&(identical(other.category, category) || other.category == category)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,listingId,sellerId,title,pricePln,photoUrl,district,category,receivedAt,createdAt);

@override
String toString() {
  return 'PurchaseModel(id: $id, listingId: $listingId, sellerId: $sellerId, title: $title, pricePln: $pricePln, photoUrl: $photoUrl, district: $district, category: $category, receivedAt: $receivedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PurchaseModelCopyWith<$Res> implements $PurchaseModelCopyWith<$Res> {
  factory _$PurchaseModelCopyWith(_PurchaseModel value, $Res Function(_PurchaseModel) _then) = __$PurchaseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String listingId, String sellerId, String title, int pricePln, String photoUrl, String district, String category, DateTime? receivedAt, DateTime? createdAt
});




}
/// @nodoc
class __$PurchaseModelCopyWithImpl<$Res>
    implements _$PurchaseModelCopyWith<$Res> {
  __$PurchaseModelCopyWithImpl(this._self, this._then);

  final _PurchaseModel _self;
  final $Res Function(_PurchaseModel) _then;

/// Create a copy of PurchaseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? sellerId = null,Object? title = null,Object? pricePln = null,Object? photoUrl = null,Object? district = null,Object? category = null,Object? receivedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_PurchaseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,pricePln: null == pricePln ? _self.pricePln : pricePln // ignore: cast_nullable_to_non_nullable
as int,photoUrl: null == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
