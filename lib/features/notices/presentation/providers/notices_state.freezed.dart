// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get id; NoticeFeedbackType get type; String? get noticeId;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedbackEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId));
}


@override
int get hashCode {
  final _this = this as NoticeFeedbackEvent;
  return Object.hash(runtimeType,_this.id,_this.type,_this.noticeId);
}

@override
String toString() {
  final _this = this as NoticeFeedbackEvent;
  return 'NoticeFeedbackEvent(id: ${_this.id}, type: ${_this.type}, noticeId: ${_this.noticeId})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int id, NoticeFeedbackType type, String? noticeId
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? noticeId = freezed,}) {
  return _then(NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackType,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedbackEvent value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackType type,  String? noticeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.type,_that.noticeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackType type,  String? noticeId)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that.id,_that.type,_that.noticeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  NoticeFeedbackType type,  String? noticeId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.type,_that.noticeId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeedbackEvent implements NoticeFeedbackEvent {
  const _NoticeFeedbackEvent({required this.id, required this.type, this.noticeId});
  

@override final  int id;
@override final  NoticeFeedbackType type;
@override final  String? noticeId;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedbackEventCopyWith<_NoticeFeedbackEvent> get copyWith => __$NoticeFeedbackEventCopyWithImpl<_NoticeFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedbackEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,noticeId);
}

@override
String toString() {
    return 'NoticeFeedbackEvent(id: $id, type: $type, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory _$NoticeFeedbackEventCopyWith(_NoticeFeedbackEvent value, $Res Function(_NoticeFeedbackEvent) _then) = __$NoticeFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int id, NoticeFeedbackType type, String? noticeId
});




}
/// @nodoc
class __$NoticeFeedbackEventCopyWithImpl<$Res>
    implements _$NoticeFeedbackEventCopyWith<$Res> {
  __$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final _NoticeFeedbackEvent _self;
  final $Res Function(_NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? noticeId = freezed,}) {
  return _then(_NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackType,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NoticesState {

 AsyncValue<List<Notice>> get notices; NoticeReadFilter get readFilter; NoticeCategory? get selectedCategory; Set<String> get expandedNoticeIds; Set<String> get pendingNoticeIds; bool get isMarkingAllRead; NoticeFeedbackEvent? get feedbackEvent;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&(identical(other.notices, _this.notices) || other.notices == _this.notices)&&(identical(other.readFilter, _this.readFilter) || other.readFilter == _this.readFilter)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&const DeepCollectionEquality().equals(other.expandedNoticeIds, _this.expandedNoticeIds)&&const DeepCollectionEquality().equals(other.pendingNoticeIds, _this.pendingNoticeIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.feedbackEvent, _this.feedbackEvent) || other.feedbackEvent == _this.feedbackEvent));
}


@override
int get hashCode {
  final _this = this as NoticesState;
  return Object.hash(runtimeType,_this.notices,_this.readFilter,_this.selectedCategory,const DeepCollectionEquality().hash(_this.expandedNoticeIds),const DeepCollectionEquality().hash(_this.pendingNoticeIds),_this.isMarkingAllRead,_this.feedbackEvent);
}

@override
String toString() {
  final _this = this as NoticesState;
  return 'NoticesState(notices: ${_this.notices}, readFilter: ${_this.readFilter}, selectedCategory: ${_this.selectedCategory}, expandedNoticeIds: ${_this.expandedNoticeIds}, pendingNoticeIds: ${_this.pendingNoticeIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, feedbackEvent: ${_this.feedbackEvent})';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<List<Notice>> notices, NoticeReadFilter readFilter, NoticeCategory? selectedCategory, Set<String> expandedNoticeIds, Set<String> pendingNoticeIds, bool isMarkingAllRead, NoticeFeedbackEvent? feedbackEvent
});


$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? readFilter = null,Object? selectedCategory = freezed,Object? expandedNoticeIds = null,Object? pendingNoticeIds = null,Object? isMarkingAllRead = null,Object? feedbackEvent = freezed,}) {
  return _then(NoticesState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Notice>>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeIds: null == expandedNoticeIds ? _self.expandedNoticeIds : expandedNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingNoticeIds: null == pendingNoticeIds ? _self.pendingNoticeIds : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<List<Notice>> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  Set<String> expandedNoticeIds,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedbackEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeIds,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.feedbackEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<List<Notice>> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  Set<String> expandedNoticeIds,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedbackEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeIds,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.feedbackEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<List<Notice>> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  Set<String> expandedNoticeIds,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? feedbackEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeIds,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.feedbackEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({this.notices = const AsyncValue<List<Notice>>.loading(), this.readFilter = NoticeReadFilter.all, this.selectedCategory,  Set<String> expandedNoticeIds = const <String>{},  Set<String> pendingNoticeIds = const <String>{}, this.isMarkingAllRead = false, this.feedbackEvent}): _expandedNoticeIds = expandedNoticeIds,_pendingNoticeIds = pendingNoticeIds,super._();
  

@override@JsonKey() final  AsyncValue<List<Notice>> notices;
@override@JsonKey() final  NoticeReadFilter readFilter;
@override final  NoticeCategory? selectedCategory;
 final  Set<String> _expandedNoticeIds;
@override@JsonKey() Set<String> get expandedNoticeIds {
  if (_expandedNoticeIds is EqualUnmodifiableSetView) return _expandedNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedNoticeIds);
}

 final  Set<String> _pendingNoticeIds;
@override@JsonKey() Set<String> get pendingNoticeIds {
  if (_pendingNoticeIds is EqualUnmodifiableSetView) return _pendingNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingNoticeIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeFeedbackEvent? feedbackEvent;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&(identical(other.notices, notices) || other.notices == notices)&&(identical(other.readFilter, readFilter) || other.readFilter == readFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&const DeepCollectionEquality().equals(other.expandedNoticeIds, _expandedNoticeIds)&&const DeepCollectionEquality().equals(other.pendingNoticeIds, _pendingNoticeIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedbackEvent, feedbackEvent) || other.feedbackEvent == feedbackEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notices,readFilter,selectedCategory,const DeepCollectionEquality().hash(_expandedNoticeIds),const DeepCollectionEquality().hash(_pendingNoticeIds),isMarkingAllRead,feedbackEvent);
}

@override
String toString() {
    return 'NoticesState(notices: $notices, readFilter: $readFilter, selectedCategory: $selectedCategory, expandedNoticeIds: $expandedNoticeIds, pendingNoticeIds: $pendingNoticeIds, isMarkingAllRead: $isMarkingAllRead, feedbackEvent: $feedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<List<Notice>> notices, NoticeReadFilter readFilter, NoticeCategory? selectedCategory, Set<String> expandedNoticeIds, Set<String> pendingNoticeIds, bool isMarkingAllRead, NoticeFeedbackEvent? feedbackEvent
});


@override $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? readFilter = null,Object? selectedCategory = freezed,Object? expandedNoticeIds = null,Object? pendingNoticeIds = null,Object? isMarkingAllRead = null,Object? feedbackEvent = freezed,}) {
  return _then(_NoticesState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Notice>>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeIds: null == expandedNoticeIds ? _self._expandedNoticeIds : expandedNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingNoticeIds: null == pendingNoticeIds ? _self._pendingNoticeIds : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}

// dart format on
