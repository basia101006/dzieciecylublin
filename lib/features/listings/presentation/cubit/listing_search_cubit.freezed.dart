// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_search_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingSearchState implements DiagnosticableTreeMixin {

 bool get isLoading; String get query; ListingFilters get filters; ListingSortOption get sort; ListingViewMode get viewMode; List<ListingModel> get results; Uint8List? get photoBytes; Map<String, DateTime> get reservations; Set<String> get pendingReservationIds; Set<String> get watchedIds; Set<String> get viewedIds; Set<String> get compareIds; bool get isCompareMode; String? get errorKey;
/// Create a copy of ListingSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingSearchStateCopyWith<ListingSearchState> get copyWith => _$ListingSearchStateCopyWithImpl<ListingSearchState>(this as ListingSearchState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListingSearchState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('query', query))..add(DiagnosticsProperty('filters', filters))..add(DiagnosticsProperty('sort', sort))..add(DiagnosticsProperty('viewMode', viewMode))..add(DiagnosticsProperty('results', results))..add(DiagnosticsProperty('photoBytes', photoBytes))..add(DiagnosticsProperty('reservations', reservations))..add(DiagnosticsProperty('pendingReservationIds', pendingReservationIds))..add(DiagnosticsProperty('watchedIds', watchedIds))..add(DiagnosticsProperty('viewedIds', viewedIds))..add(DiagnosticsProperty('compareIds', compareIds))..add(DiagnosticsProperty('isCompareMode', isCompareMode))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingSearchState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.query, query) || other.query == query)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&const DeepCollectionEquality().equals(other.results, results)&&const DeepCollectionEquality().equals(other.photoBytes, photoBytes)&&const DeepCollectionEquality().equals(other.reservations, reservations)&&const DeepCollectionEquality().equals(other.pendingReservationIds, pendingReservationIds)&&const DeepCollectionEquality().equals(other.watchedIds, watchedIds)&&const DeepCollectionEquality().equals(other.viewedIds, viewedIds)&&const DeepCollectionEquality().equals(other.compareIds, compareIds)&&(identical(other.isCompareMode, isCompareMode) || other.isCompareMode == isCompareMode)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,query,filters,sort,viewMode,const DeepCollectionEquality().hash(results),const DeepCollectionEquality().hash(photoBytes),const DeepCollectionEquality().hash(reservations),const DeepCollectionEquality().hash(pendingReservationIds),const DeepCollectionEquality().hash(watchedIds),const DeepCollectionEquality().hash(viewedIds),const DeepCollectionEquality().hash(compareIds),isCompareMode,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListingSearchState(isLoading: $isLoading, query: $query, filters: $filters, sort: $sort, viewMode: $viewMode, results: $results, photoBytes: $photoBytes, reservations: $reservations, pendingReservationIds: $pendingReservationIds, watchedIds: $watchedIds, viewedIds: $viewedIds, compareIds: $compareIds, isCompareMode: $isCompareMode, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class $ListingSearchStateCopyWith<$Res>  {
  factory $ListingSearchStateCopyWith(ListingSearchState value, $Res Function(ListingSearchState) _then) = _$ListingSearchStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, String query, ListingFilters filters, ListingSortOption sort, ListingViewMode viewMode, List<ListingModel> results, Uint8List? photoBytes, Map<String, DateTime> reservations, Set<String> pendingReservationIds, Set<String> watchedIds, Set<String> viewedIds, Set<String> compareIds, bool isCompareMode, String? errorKey
});


$ListingFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class _$ListingSearchStateCopyWithImpl<$Res>
    implements $ListingSearchStateCopyWith<$Res> {
  _$ListingSearchStateCopyWithImpl(this._self, this._then);

  final ListingSearchState _self;
  final $Res Function(ListingSearchState) _then;

/// Create a copy of ListingSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? query = null,Object? filters = null,Object? sort = null,Object? viewMode = null,Object? results = null,Object? photoBytes = freezed,Object? reservations = null,Object? pendingReservationIds = null,Object? watchedIds = null,Object? viewedIds = null,Object? compareIds = null,Object? isCompareMode = null,Object? errorKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as ListingFilters,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ListingSortOption,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as ListingViewMode,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ListingModel>,photoBytes: freezed == photoBytes ? _self.photoBytes : photoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as Map<String, DateTime>,pendingReservationIds: null == pendingReservationIds ? _self.pendingReservationIds : pendingReservationIds // ignore: cast_nullable_to_non_nullable
as Set<String>,watchedIds: null == watchedIds ? _self.watchedIds : watchedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,viewedIds: null == viewedIds ? _self.viewedIds : viewedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,compareIds: null == compareIds ? _self.compareIds : compareIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isCompareMode: null == isCompareMode ? _self.isCompareMode : isCompareMode // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ListingSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingFiltersCopyWith<$Res> get filters {
  
  return $ListingFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListingSearchState].
extension ListingSearchStatePatterns on ListingSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingSearchState value)  $default,){
final _that = this;
switch (_that) {
case _ListingSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _ListingSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  String query,  ListingFilters filters,  ListingSortOption sort,  ListingViewMode viewMode,  List<ListingModel> results,  Uint8List? photoBytes,  Map<String, DateTime> reservations,  Set<String> pendingReservationIds,  Set<String> watchedIds,  Set<String> viewedIds,  Set<String> compareIds,  bool isCompareMode,  String? errorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingSearchState() when $default != null:
return $default(_that.isLoading,_that.query,_that.filters,_that.sort,_that.viewMode,_that.results,_that.photoBytes,_that.reservations,_that.pendingReservationIds,_that.watchedIds,_that.viewedIds,_that.compareIds,_that.isCompareMode,_that.errorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  String query,  ListingFilters filters,  ListingSortOption sort,  ListingViewMode viewMode,  List<ListingModel> results,  Uint8List? photoBytes,  Map<String, DateTime> reservations,  Set<String> pendingReservationIds,  Set<String> watchedIds,  Set<String> viewedIds,  Set<String> compareIds,  bool isCompareMode,  String? errorKey)  $default,) {final _that = this;
switch (_that) {
case _ListingSearchState():
return $default(_that.isLoading,_that.query,_that.filters,_that.sort,_that.viewMode,_that.results,_that.photoBytes,_that.reservations,_that.pendingReservationIds,_that.watchedIds,_that.viewedIds,_that.compareIds,_that.isCompareMode,_that.errorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  String query,  ListingFilters filters,  ListingSortOption sort,  ListingViewMode viewMode,  List<ListingModel> results,  Uint8List? photoBytes,  Map<String, DateTime> reservations,  Set<String> pendingReservationIds,  Set<String> watchedIds,  Set<String> viewedIds,  Set<String> compareIds,  bool isCompareMode,  String? errorKey)?  $default,) {final _that = this;
switch (_that) {
case _ListingSearchState() when $default != null:
return $default(_that.isLoading,_that.query,_that.filters,_that.sort,_that.viewMode,_that.results,_that.photoBytes,_that.reservations,_that.pendingReservationIds,_that.watchedIds,_that.viewedIds,_that.compareIds,_that.isCompareMode,_that.errorKey);case _:
  return null;

}
}

}

/// @nodoc


class _ListingSearchState with DiagnosticableTreeMixin implements ListingSearchState {
  const _ListingSearchState({this.isLoading = true, this.query = '', this.filters = const ListingFilters(), this.sort = ListingSortOption.newest, this.viewMode = ListingViewMode.gallery, final  List<ListingModel> results = const <ListingModel>[], this.photoBytes, final  Map<String, DateTime> reservations = const <String, DateTime>{}, final  Set<String> pendingReservationIds = const <String>{}, final  Set<String> watchedIds = const <String>{}, final  Set<String> viewedIds = const <String>{}, final  Set<String> compareIds = const <String>{}, this.isCompareMode = false, this.errorKey}): _results = results,_reservations = reservations,_pendingReservationIds = pendingReservationIds,_watchedIds = watchedIds,_viewedIds = viewedIds,_compareIds = compareIds;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String query;
@override@JsonKey() final  ListingFilters filters;
@override@JsonKey() final  ListingSortOption sort;
@override@JsonKey() final  ListingViewMode viewMode;
 final  List<ListingModel> _results;
@override@JsonKey() List<ListingModel> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override final  Uint8List? photoBytes;
 final  Map<String, DateTime> _reservations;
@override@JsonKey() Map<String, DateTime> get reservations {
  if (_reservations is EqualUnmodifiableMapView) return _reservations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_reservations);
}

 final  Set<String> _pendingReservationIds;
@override@JsonKey() Set<String> get pendingReservationIds {
  if (_pendingReservationIds is EqualUnmodifiableSetView) return _pendingReservationIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingReservationIds);
}

 final  Set<String> _watchedIds;
@override@JsonKey() Set<String> get watchedIds {
  if (_watchedIds is EqualUnmodifiableSetView) return _watchedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_watchedIds);
}

 final  Set<String> _viewedIds;
@override@JsonKey() Set<String> get viewedIds {
  if (_viewedIds is EqualUnmodifiableSetView) return _viewedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_viewedIds);
}

 final  Set<String> _compareIds;
@override@JsonKey() Set<String> get compareIds {
  if (_compareIds is EqualUnmodifiableSetView) return _compareIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_compareIds);
}

@override@JsonKey() final  bool isCompareMode;
@override final  String? errorKey;

/// Create a copy of ListingSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingSearchStateCopyWith<_ListingSearchState> get copyWith => __$ListingSearchStateCopyWithImpl<_ListingSearchState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ListingSearchState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('query', query))..add(DiagnosticsProperty('filters', filters))..add(DiagnosticsProperty('sort', sort))..add(DiagnosticsProperty('viewMode', viewMode))..add(DiagnosticsProperty('results', results))..add(DiagnosticsProperty('photoBytes', photoBytes))..add(DiagnosticsProperty('reservations', reservations))..add(DiagnosticsProperty('pendingReservationIds', pendingReservationIds))..add(DiagnosticsProperty('watchedIds', watchedIds))..add(DiagnosticsProperty('viewedIds', viewedIds))..add(DiagnosticsProperty('compareIds', compareIds))..add(DiagnosticsProperty('isCompareMode', isCompareMode))..add(DiagnosticsProperty('errorKey', errorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingSearchState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.query, query) || other.query == query)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&const DeepCollectionEquality().equals(other._results, _results)&&const DeepCollectionEquality().equals(other.photoBytes, photoBytes)&&const DeepCollectionEquality().equals(other._reservations, _reservations)&&const DeepCollectionEquality().equals(other._pendingReservationIds, _pendingReservationIds)&&const DeepCollectionEquality().equals(other._watchedIds, _watchedIds)&&const DeepCollectionEquality().equals(other._viewedIds, _viewedIds)&&const DeepCollectionEquality().equals(other._compareIds, _compareIds)&&(identical(other.isCompareMode, isCompareMode) || other.isCompareMode == isCompareMode)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,query,filters,sort,viewMode,const DeepCollectionEquality().hash(_results),const DeepCollectionEquality().hash(photoBytes),const DeepCollectionEquality().hash(_reservations),const DeepCollectionEquality().hash(_pendingReservationIds),const DeepCollectionEquality().hash(_watchedIds),const DeepCollectionEquality().hash(_viewedIds),const DeepCollectionEquality().hash(_compareIds),isCompareMode,errorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ListingSearchState(isLoading: $isLoading, query: $query, filters: $filters, sort: $sort, viewMode: $viewMode, results: $results, photoBytes: $photoBytes, reservations: $reservations, pendingReservationIds: $pendingReservationIds, watchedIds: $watchedIds, viewedIds: $viewedIds, compareIds: $compareIds, isCompareMode: $isCompareMode, errorKey: $errorKey)';
}


}

/// @nodoc
abstract mixin class _$ListingSearchStateCopyWith<$Res> implements $ListingSearchStateCopyWith<$Res> {
  factory _$ListingSearchStateCopyWith(_ListingSearchState value, $Res Function(_ListingSearchState) _then) = __$ListingSearchStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, String query, ListingFilters filters, ListingSortOption sort, ListingViewMode viewMode, List<ListingModel> results, Uint8List? photoBytes, Map<String, DateTime> reservations, Set<String> pendingReservationIds, Set<String> watchedIds, Set<String> viewedIds, Set<String> compareIds, bool isCompareMode, String? errorKey
});


@override $ListingFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class __$ListingSearchStateCopyWithImpl<$Res>
    implements _$ListingSearchStateCopyWith<$Res> {
  __$ListingSearchStateCopyWithImpl(this._self, this._then);

  final _ListingSearchState _self;
  final $Res Function(_ListingSearchState) _then;

/// Create a copy of ListingSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? query = null,Object? filters = null,Object? sort = null,Object? viewMode = null,Object? results = null,Object? photoBytes = freezed,Object? reservations = null,Object? pendingReservationIds = null,Object? watchedIds = null,Object? viewedIds = null,Object? compareIds = null,Object? isCompareMode = null,Object? errorKey = freezed,}) {
  return _then(_ListingSearchState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as ListingFilters,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ListingSortOption,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as ListingViewMode,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ListingModel>,photoBytes: freezed == photoBytes ? _self.photoBytes : photoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as Map<String, DateTime>,pendingReservationIds: null == pendingReservationIds ? _self._pendingReservationIds : pendingReservationIds // ignore: cast_nullable_to_non_nullable
as Set<String>,watchedIds: null == watchedIds ? _self._watchedIds : watchedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,viewedIds: null == viewedIds ? _self._viewedIds : viewedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,compareIds: null == compareIds ? _self._compareIds : compareIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isCompareMode: null == isCompareMode ? _self.isCompareMode : isCompareMode // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ListingSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingFiltersCopyWith<$Res> get filters {
  
  return $ListingFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}

// dart format on
