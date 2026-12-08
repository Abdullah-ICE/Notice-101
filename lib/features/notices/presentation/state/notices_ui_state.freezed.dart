// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesUiState {

 NoticesLoadStatus get status; List<Notice> get allNotices; NoticeFilter get selectedFilter; Set<String> get expandedNoticeIds; Set<String> get inFlightReadIds; bool get isMarkingAllRead; NoticesUiEvent? get pendingEvent;
/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesUiStateCopyWith<NoticesUiState> get copyWith => _$NoticesUiStateCopyWithImpl<NoticesUiState>(this as NoticesUiState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesUiState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.allNotices, allNotices)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other.expandedNoticeIds, expandedNoticeIds)&&const DeepCollectionEquality().equals(other.inFlightReadIds, inFlightReadIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.pendingEvent, pendingEvent) || other.pendingEvent == pendingEvent));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(allNotices),selectedFilter,const DeepCollectionEquality().hash(expandedNoticeIds),const DeepCollectionEquality().hash(inFlightReadIds),isMarkingAllRead,pendingEvent);

@override
String toString() {
  return 'NoticesUiState(status: $status, allNotices: $allNotices, selectedFilter: $selectedFilter, expandedNoticeIds: $expandedNoticeIds, inFlightReadIds: $inFlightReadIds, isMarkingAllRead: $isMarkingAllRead, pendingEvent: $pendingEvent)';
}


}

/// @nodoc
abstract mixin class $NoticesUiStateCopyWith<$Res>  {
  factory $NoticesUiStateCopyWith(NoticesUiState value, $Res Function(NoticesUiState) _then) = _$NoticesUiStateCopyWithImpl;
@useResult
$Res call({
 NoticesLoadStatus status, List<Notice> allNotices, NoticeFilter selectedFilter, Set<String> expandedNoticeIds, Set<String> inFlightReadIds, bool isMarkingAllRead, NoticesUiEvent? pendingEvent
});


$NoticesUiEventCopyWith<$Res>? get pendingEvent;

}
/// @nodoc
class _$NoticesUiStateCopyWithImpl<$Res>
    implements $NoticesUiStateCopyWith<$Res> {
  _$NoticesUiStateCopyWithImpl(this._self, this._then);

  final NoticesUiState _self;
  final $Res Function(NoticesUiState) _then;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? allNotices = null,Object? selectedFilter = null,Object? expandedNoticeIds = null,Object? inFlightReadIds = null,Object? isMarkingAllRead = null,Object? pendingEvent = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoticesLoadStatus,allNotices: null == allNotices ? _self.allNotices : allNotices // ignore: cast_nullable_to_non_nullable
as List<Notice>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeIds: null == expandedNoticeIds ? _self.expandedNoticeIds : expandedNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightReadIds: null == inFlightReadIds ? _self.inFlightReadIds : inFlightReadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,pendingEvent: freezed == pendingEvent ? _self.pendingEvent : pendingEvent // ignore: cast_nullable_to_non_nullable
as NoticesUiEvent?,
  ));
}
/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticesUiEventCopyWith<$Res>? get pendingEvent {
    if (_self.pendingEvent == null) {
    return null;
  }

  return $NoticesUiEventCopyWith<$Res>(_self.pendingEvent!, (value) {
    return _then(_self.copyWith(pendingEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesUiState].
extension NoticesUiStatePatterns on NoticesUiState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesUiState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesUiState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesUiState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesUiState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticesLoadStatus status,  List<Notice> allNotices,  NoticeFilter selectedFilter,  Set<String> expandedNoticeIds,  Set<String> inFlightReadIds,  bool isMarkingAllRead,  NoticesUiEvent? pendingEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that.status,_that.allNotices,_that.selectedFilter,_that.expandedNoticeIds,_that.inFlightReadIds,_that.isMarkingAllRead,_that.pendingEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticesLoadStatus status,  List<Notice> allNotices,  NoticeFilter selectedFilter,  Set<String> expandedNoticeIds,  Set<String> inFlightReadIds,  bool isMarkingAllRead,  NoticesUiEvent? pendingEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticesUiState():
return $default(_that.status,_that.allNotices,_that.selectedFilter,_that.expandedNoticeIds,_that.inFlightReadIds,_that.isMarkingAllRead,_that.pendingEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticesLoadStatus status,  List<Notice> allNotices,  NoticeFilter selectedFilter,  Set<String> expandedNoticeIds,  Set<String> inFlightReadIds,  bool isMarkingAllRead,  NoticesUiEvent? pendingEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that.status,_that.allNotices,_that.selectedFilter,_that.expandedNoticeIds,_that.inFlightReadIds,_that.isMarkingAllRead,_that.pendingEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesUiState extends NoticesUiState {
  const _NoticesUiState({this.status = NoticesLoadStatus.loading, final  List<Notice> allNotices = const <Notice>[], this.selectedFilter = NoticeFilter.all, final  Set<String> expandedNoticeIds = const <String>{}, final  Set<String> inFlightReadIds = const <String>{}, this.isMarkingAllRead = false, this.pendingEvent}): _allNotices = allNotices,_expandedNoticeIds = expandedNoticeIds,_inFlightReadIds = inFlightReadIds,super._();
  

@override@JsonKey() final  NoticesLoadStatus status;
 final  List<Notice> _allNotices;
@override@JsonKey() List<Notice> get allNotices {
  if (_allNotices is EqualUnmodifiableListView) return _allNotices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allNotices);
}

@override@JsonKey() final  NoticeFilter selectedFilter;
 final  Set<String> _expandedNoticeIds;
@override@JsonKey() Set<String> get expandedNoticeIds {
  if (_expandedNoticeIds is EqualUnmodifiableSetView) return _expandedNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedNoticeIds);
}

 final  Set<String> _inFlightReadIds;
@override@JsonKey() Set<String> get inFlightReadIds {
  if (_inFlightReadIds is EqualUnmodifiableSetView) return _inFlightReadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightReadIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticesUiEvent? pendingEvent;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesUiStateCopyWith<_NoticesUiState> get copyWith => __$NoticesUiStateCopyWithImpl<_NoticesUiState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesUiState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._allNotices, _allNotices)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other._expandedNoticeIds, _expandedNoticeIds)&&const DeepCollectionEquality().equals(other._inFlightReadIds, _inFlightReadIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.pendingEvent, pendingEvent) || other.pendingEvent == pendingEvent));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_allNotices),selectedFilter,const DeepCollectionEquality().hash(_expandedNoticeIds),const DeepCollectionEquality().hash(_inFlightReadIds),isMarkingAllRead,pendingEvent);

@override
String toString() {
  return 'NoticesUiState(status: $status, allNotices: $allNotices, selectedFilter: $selectedFilter, expandedNoticeIds: $expandedNoticeIds, inFlightReadIds: $inFlightReadIds, isMarkingAllRead: $isMarkingAllRead, pendingEvent: $pendingEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticesUiStateCopyWith<$Res> implements $NoticesUiStateCopyWith<$Res> {
  factory _$NoticesUiStateCopyWith(_NoticesUiState value, $Res Function(_NoticesUiState) _then) = __$NoticesUiStateCopyWithImpl;
@override @useResult
$Res call({
 NoticesLoadStatus status, List<Notice> allNotices, NoticeFilter selectedFilter, Set<String> expandedNoticeIds, Set<String> inFlightReadIds, bool isMarkingAllRead, NoticesUiEvent? pendingEvent
});


@override $NoticesUiEventCopyWith<$Res>? get pendingEvent;

}
/// @nodoc
class __$NoticesUiStateCopyWithImpl<$Res>
    implements _$NoticesUiStateCopyWith<$Res> {
  __$NoticesUiStateCopyWithImpl(this._self, this._then);

  final _NoticesUiState _self;
  final $Res Function(_NoticesUiState) _then;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? allNotices = null,Object? selectedFilter = null,Object? expandedNoticeIds = null,Object? inFlightReadIds = null,Object? isMarkingAllRead = null,Object? pendingEvent = freezed,}) {
  return _then(_NoticesUiState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoticesLoadStatus,allNotices: null == allNotices ? _self._allNotices : allNotices // ignore: cast_nullable_to_non_nullable
as List<Notice>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeIds: null == expandedNoticeIds ? _self._expandedNoticeIds : expandedNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightReadIds: null == inFlightReadIds ? _self._inFlightReadIds : inFlightReadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,pendingEvent: freezed == pendingEvent ? _self.pendingEvent : pendingEvent // ignore: cast_nullable_to_non_nullable
as NoticesUiEvent?,
  ));
}

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticesUiEventCopyWith<$Res>? get pendingEvent {
    if (_self.pendingEvent == null) {
    return null;
  }

  return $NoticesUiEventCopyWith<$Res>(_self.pendingEvent!, (value) {
    return _then(_self.copyWith(pendingEvent: value));
  });
}
}

// dart format on
