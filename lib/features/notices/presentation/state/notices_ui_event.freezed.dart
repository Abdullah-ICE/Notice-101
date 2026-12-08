// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_ui_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesUiEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesUiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticesUiEvent()';
}


}

/// @nodoc
class $NoticesUiEventCopyWith<$Res>  {
$NoticesUiEventCopyWith(NoticesUiEvent _, $Res Function(NoticesUiEvent) __);
}


/// Adds pattern-matching-related methods to [NoticesUiEvent].
extension NoticesUiEventPatterns on NoticesUiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SaveFailedEvent value)?  saveFailed,TResult Function( ReadStateToggledEvent value)?  readStateToggled,TResult Function( AttachmentTappedEvent value)?  attachmentTapped,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SaveFailedEvent() when saveFailed != null:
return saveFailed(_that);case ReadStateToggledEvent() when readStateToggled != null:
return readStateToggled(_that);case AttachmentTappedEvent() when attachmentTapped != null:
return attachmentTapped(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SaveFailedEvent value)  saveFailed,required TResult Function( ReadStateToggledEvent value)  readStateToggled,required TResult Function( AttachmentTappedEvent value)  attachmentTapped,}){
final _that = this;
switch (_that) {
case SaveFailedEvent():
return saveFailed(_that);case ReadStateToggledEvent():
return readStateToggled(_that);case AttachmentTappedEvent():
return attachmentTapped(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SaveFailedEvent value)?  saveFailed,TResult? Function( ReadStateToggledEvent value)?  readStateToggled,TResult? Function( AttachmentTappedEvent value)?  attachmentTapped,}){
final _that = this;
switch (_that) {
case SaveFailedEvent() when saveFailed != null:
return saveFailed(_that);case ReadStateToggledEvent() when readStateToggled != null:
return readStateToggled(_that);case AttachmentTappedEvent() when attachmentTapped != null:
return attachmentTapped(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? noticeId,  bool isMarkAll)?  saveFailed,TResult Function( String noticeId,  bool isRead)?  readStateToggled,TResult Function( String url)?  attachmentTapped,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SaveFailedEvent() when saveFailed != null:
return saveFailed(_that.noticeId,_that.isMarkAll);case ReadStateToggledEvent() when readStateToggled != null:
return readStateToggled(_that.noticeId,_that.isRead);case AttachmentTappedEvent() when attachmentTapped != null:
return attachmentTapped(_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? noticeId,  bool isMarkAll)  saveFailed,required TResult Function( String noticeId,  bool isRead)  readStateToggled,required TResult Function( String url)  attachmentTapped,}) {final _that = this;
switch (_that) {
case SaveFailedEvent():
return saveFailed(_that.noticeId,_that.isMarkAll);case ReadStateToggledEvent():
return readStateToggled(_that.noticeId,_that.isRead);case AttachmentTappedEvent():
return attachmentTapped(_that.url);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? noticeId,  bool isMarkAll)?  saveFailed,TResult? Function( String noticeId,  bool isRead)?  readStateToggled,TResult? Function( String url)?  attachmentTapped,}) {final _that = this;
switch (_that) {
case SaveFailedEvent() when saveFailed != null:
return saveFailed(_that.noticeId,_that.isMarkAll);case ReadStateToggledEvent() when readStateToggled != null:
return readStateToggled(_that.noticeId,_that.isRead);case AttachmentTappedEvent() when attachmentTapped != null:
return attachmentTapped(_that.url);case _:
  return null;

}
}

}

/// @nodoc


class SaveFailedEvent implements NoticesUiEvent {
  const SaveFailedEvent({this.noticeId, this.isMarkAll = false});
  

 final  String? noticeId;
@JsonKey() final  bool isMarkAll;

/// Create a copy of NoticesUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveFailedEventCopyWith<SaveFailedEvent> get copyWith => _$SaveFailedEventCopyWithImpl<SaveFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveFailedEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.isMarkAll, isMarkAll) || other.isMarkAll == isMarkAll));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,isMarkAll);

@override
String toString() {
  return 'NoticesUiEvent.saveFailed(noticeId: $noticeId, isMarkAll: $isMarkAll)';
}


}

/// @nodoc
abstract mixin class $SaveFailedEventCopyWith<$Res> implements $NoticesUiEventCopyWith<$Res> {
  factory $SaveFailedEventCopyWith(SaveFailedEvent value, $Res Function(SaveFailedEvent) _then) = _$SaveFailedEventCopyWithImpl;
@useResult
$Res call({
 String? noticeId, bool isMarkAll
});




}
/// @nodoc
class _$SaveFailedEventCopyWithImpl<$Res>
    implements $SaveFailedEventCopyWith<$Res> {
  _$SaveFailedEventCopyWithImpl(this._self, this._then);

  final SaveFailedEvent _self;
  final $Res Function(SaveFailedEvent) _then;

/// Create a copy of NoticesUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = freezed,Object? isMarkAll = null,}) {
  return _then(SaveFailedEvent(
noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,isMarkAll: null == isMarkAll ? _self.isMarkAll : isMarkAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ReadStateToggledEvent implements NoticesUiEvent {
  const ReadStateToggledEvent({required this.noticeId, required this.isRead});
  

 final  String noticeId;
 final  bool isRead;

/// Create a copy of NoticesUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadStateToggledEventCopyWith<ReadStateToggledEvent> get copyWith => _$ReadStateToggledEventCopyWithImpl<ReadStateToggledEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadStateToggledEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,isRead);

@override
String toString() {
  return 'NoticesUiEvent.readStateToggled(noticeId: $noticeId, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class $ReadStateToggledEventCopyWith<$Res> implements $NoticesUiEventCopyWith<$Res> {
  factory $ReadStateToggledEventCopyWith(ReadStateToggledEvent value, $Res Function(ReadStateToggledEvent) _then) = _$ReadStateToggledEventCopyWithImpl;
@useResult
$Res call({
 String noticeId, bool isRead
});




}
/// @nodoc
class _$ReadStateToggledEventCopyWithImpl<$Res>
    implements $ReadStateToggledEventCopyWith<$Res> {
  _$ReadStateToggledEventCopyWithImpl(this._self, this._then);

  final ReadStateToggledEvent _self;
  final $Res Function(ReadStateToggledEvent) _then;

/// Create a copy of NoticesUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? isRead = null,}) {
  return _then(ReadStateToggledEvent(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AttachmentTappedEvent implements NoticesUiEvent {
  const AttachmentTappedEvent({required this.url});
  

 final  String url;

/// Create a copy of NoticesUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttachmentTappedEventCopyWith<AttachmentTappedEvent> get copyWith => _$AttachmentTappedEventCopyWithImpl<AttachmentTappedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentTappedEvent&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,url);

@override
String toString() {
  return 'NoticesUiEvent.attachmentTapped(url: $url)';
}


}

/// @nodoc
abstract mixin class $AttachmentTappedEventCopyWith<$Res> implements $NoticesUiEventCopyWith<$Res> {
  factory $AttachmentTappedEventCopyWith(AttachmentTappedEvent value, $Res Function(AttachmentTappedEvent) _then) = _$AttachmentTappedEventCopyWithImpl;
@useResult
$Res call({
 String url
});




}
/// @nodoc
class _$AttachmentTappedEventCopyWithImpl<$Res>
    implements $AttachmentTappedEventCopyWith<$Res> {
  _$AttachmentTappedEventCopyWithImpl(this._self, this._then);

  final AttachmentTappedEvent _self;
  final $Res Function(AttachmentTappedEvent) _then;

/// Create a copy of NoticesUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(AttachmentTappedEvent(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
