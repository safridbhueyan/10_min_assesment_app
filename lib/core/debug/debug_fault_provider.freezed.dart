// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_fault_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugFaultState {

 bool get failNextLoadOnce; bool get failNextSaveOnce; bool get forceEmptyOnce;
/// Create a copy of DebugFaultState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugFaultStateCopyWith<DebugFaultState> get copyWith => _$DebugFaultStateCopyWithImpl<DebugFaultState>(this as DebugFaultState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DebugFaultState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugFaultState&&(identical(other.failNextLoadOnce, _this.failNextLoadOnce) || other.failNextLoadOnce == _this.failNextLoadOnce)&&(identical(other.failNextSaveOnce, _this.failNextSaveOnce) || other.failNextSaveOnce == _this.failNextSaveOnce)&&(identical(other.forceEmptyOnce, _this.forceEmptyOnce) || other.forceEmptyOnce == _this.forceEmptyOnce));
}


@override
int get hashCode {
  final _this = this as DebugFaultState;
  return Object.hash(runtimeType,_this.failNextLoadOnce,_this.failNextSaveOnce,_this.forceEmptyOnce);
}

@override
String toString() {
  final _this = this as DebugFaultState;
  return 'DebugFaultState(failNextLoadOnce: ${_this.failNextLoadOnce}, failNextSaveOnce: ${_this.failNextSaveOnce}, forceEmptyOnce: ${_this.forceEmptyOnce})';
}


}

/// @nodoc
abstract mixin class $DebugFaultStateCopyWith<$Res>  {
  factory $DebugFaultStateCopyWith(DebugFaultState value, $Res Function(DebugFaultState) _then) = _$DebugFaultStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool forceEmptyOnce
});




}
/// @nodoc
class _$DebugFaultStateCopyWithImpl<$Res>
    implements $DebugFaultStateCopyWith<$Res> {
  _$DebugFaultStateCopyWithImpl(this._self, this._then);

  final DebugFaultState _self;
  final $Res Function(DebugFaultState) _then;

/// Create a copy of DebugFaultState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? forceEmptyOnce = null,}) {
  return _then(DebugFaultState(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,forceEmptyOnce: null == forceEmptyOnce ? _self.forceEmptyOnce : forceEmptyOnce // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugFaultState].
extension DebugFaultStatePatterns on DebugFaultState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugFaultState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugFaultState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugFaultState value)  $default,){
final _that = this;
switch (_that) {
case _DebugFaultState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugFaultState value)?  $default,){
final _that = this;
switch (_that) {
case _DebugFaultState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool forceEmptyOnce)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugFaultState() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.forceEmptyOnce);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool forceEmptyOnce)  $default,) {final _that = this;
switch (_that) {
case _DebugFaultState():
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.forceEmptyOnce);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool forceEmptyOnce)?  $default,) {final _that = this;
switch (_that) {
case _DebugFaultState() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.forceEmptyOnce);case _:
  return null;

}
}

}

/// @nodoc


class _DebugFaultState implements DebugFaultState {
  const _DebugFaultState({this.failNextLoadOnce = false, this.failNextSaveOnce = false, this.forceEmptyOnce = false});
  

@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;
@override@JsonKey() final  bool forceEmptyOnce;

/// Create a copy of DebugFaultState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugFaultStateCopyWith<_DebugFaultState> get copyWith => __$DebugFaultStateCopyWithImpl<_DebugFaultState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugFaultState&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.forceEmptyOnce, forceEmptyOnce) || other.forceEmptyOnce == forceEmptyOnce));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,forceEmptyOnce);
}

@override
String toString() {
    return 'DebugFaultState(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, forceEmptyOnce: $forceEmptyOnce)';
}


}

/// @nodoc
abstract mixin class _$DebugFaultStateCopyWith<$Res> implements $DebugFaultStateCopyWith<$Res> {
  factory _$DebugFaultStateCopyWith(_DebugFaultState value, $Res Function(_DebugFaultState) _then) = __$DebugFaultStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool forceEmptyOnce
});




}
/// @nodoc
class __$DebugFaultStateCopyWithImpl<$Res>
    implements _$DebugFaultStateCopyWith<$Res> {
  __$DebugFaultStateCopyWithImpl(this._self, this._then);

  final _DebugFaultState _self;
  final $Res Function(_DebugFaultState) _then;

/// Create a copy of DebugFaultState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? forceEmptyOnce = null,}) {
  return _then(_DebugFaultState(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,forceEmptyOnce: null == forceEmptyOnce ? _self.forceEmptyOnce : forceEmptyOnce // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
