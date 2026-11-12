// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_thread_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatThreadState implements DiagnosticableTreeMixin {

 String get userId; bool get isLoading; List<ChatMessageModel> get messages; bool get isSending; bool get deleted; String? get errorKey; String? get sendErrorKey;
/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatThreadStateCopyWith<ChatThreadState> get copyWith => _$ChatThreadStateCopyWithImpl<ChatThreadState>(this as ChatThreadState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ChatThreadState'))
    ..add(DiagnosticsProperty('userId', userId))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('messages', messages))..add(DiagnosticsProperty('isSending', isSending))..add(DiagnosticsProperty('deleted', deleted))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('sendErrorKey', sendErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatThreadState&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.sendErrorKey, sendErrorKey) || other.sendErrorKey == sendErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isLoading,const DeepCollectionEquality().hash(messages),isSending,deleted,errorKey,sendErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ChatThreadState(userId: $userId, isLoading: $isLoading, messages: $messages, isSending: $isSending, deleted: $deleted, errorKey: $errorKey, sendErrorKey: $sendErrorKey)';
}


}

/// @nodoc
abstract mixin class $ChatThreadStateCopyWith<$Res>  {
  factory $ChatThreadStateCopyWith(ChatThreadState value, $Res Function(ChatThreadState) _then) = _$ChatThreadStateCopyWithImpl;
@useResult
$Res call({
 String userId, bool isLoading, List<ChatMessageModel> messages, bool isSending, bool deleted, String? errorKey, String? sendErrorKey
});




}
/// @nodoc
class _$ChatThreadStateCopyWithImpl<$Res>
    implements $ChatThreadStateCopyWith<$Res> {
  _$ChatThreadStateCopyWithImpl(this._self, this._then);

  final ChatThreadState _self;
  final $Res Function(ChatThreadState) _then;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? isLoading = null,Object? messages = null,Object? isSending = null,Object? deleted = null,Object? errorKey = freezed,Object? sendErrorKey = freezed,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageModel>,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,sendErrorKey: freezed == sendErrorKey ? _self.sendErrorKey : sendErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatThreadState].
extension ChatThreadStatePatterns on ChatThreadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatThreadState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatThreadState value)  $default,){
final _that = this;
switch (_that) {
case _ChatThreadState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatThreadState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  bool isLoading,  List<ChatMessageModel> messages,  bool isSending,  bool deleted,  String? errorKey,  String? sendErrorKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
return $default(_that.userId,_that.isLoading,_that.messages,_that.isSending,_that.deleted,_that.errorKey,_that.sendErrorKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  bool isLoading,  List<ChatMessageModel> messages,  bool isSending,  bool deleted,  String? errorKey,  String? sendErrorKey)  $default,) {final _that = this;
switch (_that) {
case _ChatThreadState():
return $default(_that.userId,_that.isLoading,_that.messages,_that.isSending,_that.deleted,_that.errorKey,_that.sendErrorKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  bool isLoading,  List<ChatMessageModel> messages,  bool isSending,  bool deleted,  String? errorKey,  String? sendErrorKey)?  $default,) {final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
return $default(_that.userId,_that.isLoading,_that.messages,_that.isSending,_that.deleted,_that.errorKey,_that.sendErrorKey);case _:
  return null;

}
}

}

/// @nodoc


class _ChatThreadState with DiagnosticableTreeMixin implements ChatThreadState {
  const _ChatThreadState({this.userId = '', this.isLoading = true, final  List<ChatMessageModel> messages = const <ChatMessageModel>[], this.isSending = false, this.deleted = false, this.errorKey, this.sendErrorKey}): _messages = messages;
  

@override@JsonKey() final  String userId;
@override@JsonKey() final  bool isLoading;
 final  List<ChatMessageModel> _messages;
@override@JsonKey() List<ChatMessageModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override@JsonKey() final  bool isSending;
@override@JsonKey() final  bool deleted;
@override final  String? errorKey;
@override final  String? sendErrorKey;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatThreadStateCopyWith<_ChatThreadState> get copyWith => __$ChatThreadStateCopyWithImpl<_ChatThreadState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ChatThreadState'))
    ..add(DiagnosticsProperty('userId', userId))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('messages', messages))..add(DiagnosticsProperty('isSending', isSending))..add(DiagnosticsProperty('deleted', deleted))..add(DiagnosticsProperty('errorKey', errorKey))..add(DiagnosticsProperty('sendErrorKey', sendErrorKey));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatThreadState&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.errorKey, errorKey) || other.errorKey == errorKey)&&(identical(other.sendErrorKey, sendErrorKey) || other.sendErrorKey == sendErrorKey));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isLoading,const DeepCollectionEquality().hash(_messages),isSending,deleted,errorKey,sendErrorKey);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ChatThreadState(userId: $userId, isLoading: $isLoading, messages: $messages, isSending: $isSending, deleted: $deleted, errorKey: $errorKey, sendErrorKey: $sendErrorKey)';
}


}

/// @nodoc
abstract mixin class _$ChatThreadStateCopyWith<$Res> implements $ChatThreadStateCopyWith<$Res> {
  factory _$ChatThreadStateCopyWith(_ChatThreadState value, $Res Function(_ChatThreadState) _then) = __$ChatThreadStateCopyWithImpl;
@override @useResult
$Res call({
 String userId, bool isLoading, List<ChatMessageModel> messages, bool isSending, bool deleted, String? errorKey, String? sendErrorKey
});




}
/// @nodoc
class __$ChatThreadStateCopyWithImpl<$Res>
    implements _$ChatThreadStateCopyWith<$Res> {
  __$ChatThreadStateCopyWithImpl(this._self, this._then);

  final _ChatThreadState _self;
  final $Res Function(_ChatThreadState) _then;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? isLoading = null,Object? messages = null,Object? isSending = null,Object? deleted = null,Object? errorKey = freezed,Object? sendErrorKey = freezed,}) {
  return _then(_ChatThreadState(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageModel>,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,errorKey: freezed == errorKey ? _self.errorKey : errorKey // ignore: cast_nullable_to_non_nullable
as String?,sendErrorKey: freezed == sendErrorKey ? _self.sendErrorKey : sendErrorKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
