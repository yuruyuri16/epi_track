// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_case_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddCaseEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCaseEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddCaseEvent()';
}


}

/// @nodoc
class $AddCaseEventCopyWith<$Res>  {
$AddCaseEventCopyWith(AddCaseEvent _, $Res Function(AddCaseEvent) __);
}


/// Adds pattern-matching-related methods to [AddCaseEvent].
extension AddCaseEventPatterns on AddCaseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _ConditionChanged value)?  conditionChanged,TResult Function( _RegionCodeChanged value)?  regionCodeChanged,TResult Function( _LatitudeChanged value)?  latitudeChanged,TResult Function( _LongitudeChanged value)?  longitudeChanged,TResult Function( _Submit value)?  submit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _ConditionChanged() when conditionChanged != null:
return conditionChanged(_that);case _RegionCodeChanged() when regionCodeChanged != null:
return regionCodeChanged(_that);case _LatitudeChanged() when latitudeChanged != null:
return latitudeChanged(_that);case _LongitudeChanged() when longitudeChanged != null:
return longitudeChanged(_that);case _Submit() when submit != null:
return submit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _ConditionChanged value)  conditionChanged,required TResult Function( _RegionCodeChanged value)  regionCodeChanged,required TResult Function( _LatitudeChanged value)  latitudeChanged,required TResult Function( _LongitudeChanged value)  longitudeChanged,required TResult Function( _Submit value)  submit,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _ConditionChanged():
return conditionChanged(_that);case _RegionCodeChanged():
return regionCodeChanged(_that);case _LatitudeChanged():
return latitudeChanged(_that);case _LongitudeChanged():
return longitudeChanged(_that);case _Submit():
return submit(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _ConditionChanged value)?  conditionChanged,TResult? Function( _RegionCodeChanged value)?  regionCodeChanged,TResult? Function( _LatitudeChanged value)?  latitudeChanged,TResult? Function( _LongitudeChanged value)?  longitudeChanged,TResult? Function( _Submit value)?  submit,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _ConditionChanged() when conditionChanged != null:
return conditionChanged(_that);case _RegionCodeChanged() when regionCodeChanged != null:
return regionCodeChanged(_that);case _LatitudeChanged() when latitudeChanged != null:
return latitudeChanged(_that);case _LongitudeChanged() when longitudeChanged != null:
return longitudeChanged(_that);case _Submit() when submit != null:
return submit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String condition)?  conditionChanged,TResult Function( String regionCode)?  regionCodeChanged,TResult Function( double latitude)?  latitudeChanged,TResult Function( double longitude)?  longitudeChanged,TResult Function()?  submit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _ConditionChanged() when conditionChanged != null:
return conditionChanged(_that.condition);case _RegionCodeChanged() when regionCodeChanged != null:
return regionCodeChanged(_that.regionCode);case _LatitudeChanged() when latitudeChanged != null:
return latitudeChanged(_that.latitude);case _LongitudeChanged() when longitudeChanged != null:
return longitudeChanged(_that.longitude);case _Submit() when submit != null:
return submit();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String condition)  conditionChanged,required TResult Function( String regionCode)  regionCodeChanged,required TResult Function( double latitude)  latitudeChanged,required TResult Function( double longitude)  longitudeChanged,required TResult Function()  submit,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _ConditionChanged():
return conditionChanged(_that.condition);case _RegionCodeChanged():
return regionCodeChanged(_that.regionCode);case _LatitudeChanged():
return latitudeChanged(_that.latitude);case _LongitudeChanged():
return longitudeChanged(_that.longitude);case _Submit():
return submit();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String condition)?  conditionChanged,TResult? Function( String regionCode)?  regionCodeChanged,TResult? Function( double latitude)?  latitudeChanged,TResult? Function( double longitude)?  longitudeChanged,TResult? Function()?  submit,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _ConditionChanged() when conditionChanged != null:
return conditionChanged(_that.condition);case _RegionCodeChanged() when regionCodeChanged != null:
return regionCodeChanged(_that.regionCode);case _LatitudeChanged() when latitudeChanged != null:
return latitudeChanged(_that.latitude);case _LongitudeChanged() when longitudeChanged != null:
return longitudeChanged(_that.longitude);case _Submit() when submit != null:
return submit();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements AddCaseEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddCaseEvent.started()';
}


}




/// @nodoc


class _ConditionChanged implements AddCaseEvent {
  const _ConditionChanged(this.condition);
  

 final  String condition;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConditionChangedCopyWith<_ConditionChanged> get copyWith => __$ConditionChangedCopyWithImpl<_ConditionChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConditionChanged&&(identical(other.condition, condition) || other.condition == condition));
}


@override
int get hashCode => Object.hash(runtimeType,condition);

@override
String toString() {
  return 'AddCaseEvent.conditionChanged(condition: $condition)';
}


}

/// @nodoc
abstract mixin class _$ConditionChangedCopyWith<$Res> implements $AddCaseEventCopyWith<$Res> {
  factory _$ConditionChangedCopyWith(_ConditionChanged value, $Res Function(_ConditionChanged) _then) = __$ConditionChangedCopyWithImpl;
@useResult
$Res call({
 String condition
});




}
/// @nodoc
class __$ConditionChangedCopyWithImpl<$Res>
    implements _$ConditionChangedCopyWith<$Res> {
  __$ConditionChangedCopyWithImpl(this._self, this._then);

  final _ConditionChanged _self;
  final $Res Function(_ConditionChanged) _then;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? condition = null,}) {
  return _then(_ConditionChanged(
null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RegionCodeChanged implements AddCaseEvent {
  const _RegionCodeChanged(this.regionCode);
  

 final  String regionCode;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegionCodeChangedCopyWith<_RegionCodeChanged> get copyWith => __$RegionCodeChangedCopyWithImpl<_RegionCodeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegionCodeChanged&&(identical(other.regionCode, regionCode) || other.regionCode == regionCode));
}


@override
int get hashCode => Object.hash(runtimeType,regionCode);

@override
String toString() {
  return 'AddCaseEvent.regionCodeChanged(regionCode: $regionCode)';
}


}

/// @nodoc
abstract mixin class _$RegionCodeChangedCopyWith<$Res> implements $AddCaseEventCopyWith<$Res> {
  factory _$RegionCodeChangedCopyWith(_RegionCodeChanged value, $Res Function(_RegionCodeChanged) _then) = __$RegionCodeChangedCopyWithImpl;
@useResult
$Res call({
 String regionCode
});




}
/// @nodoc
class __$RegionCodeChangedCopyWithImpl<$Res>
    implements _$RegionCodeChangedCopyWith<$Res> {
  __$RegionCodeChangedCopyWithImpl(this._self, this._then);

  final _RegionCodeChanged _self;
  final $Res Function(_RegionCodeChanged) _then;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? regionCode = null,}) {
  return _then(_RegionCodeChanged(
null == regionCode ? _self.regionCode : regionCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LatitudeChanged implements AddCaseEvent {
  const _LatitudeChanged(this.latitude);
  

 final  double latitude;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatitudeChangedCopyWith<_LatitudeChanged> get copyWith => __$LatitudeChangedCopyWithImpl<_LatitudeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatitudeChanged&&(identical(other.latitude, latitude) || other.latitude == latitude));
}


@override
int get hashCode => Object.hash(runtimeType,latitude);

@override
String toString() {
  return 'AddCaseEvent.latitudeChanged(latitude: $latitude)';
}


}

/// @nodoc
abstract mixin class _$LatitudeChangedCopyWith<$Res> implements $AddCaseEventCopyWith<$Res> {
  factory _$LatitudeChangedCopyWith(_LatitudeChanged value, $Res Function(_LatitudeChanged) _then) = __$LatitudeChangedCopyWithImpl;
@useResult
$Res call({
 double latitude
});




}
/// @nodoc
class __$LatitudeChangedCopyWithImpl<$Res>
    implements _$LatitudeChangedCopyWith<$Res> {
  __$LatitudeChangedCopyWithImpl(this._self, this._then);

  final _LatitudeChanged _self;
  final $Res Function(_LatitudeChanged) _then;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? latitude = null,}) {
  return _then(_LatitudeChanged(
null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _LongitudeChanged implements AddCaseEvent {
  const _LongitudeChanged(this.longitude);
  

 final  double longitude;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LongitudeChangedCopyWith<_LongitudeChanged> get copyWith => __$LongitudeChangedCopyWithImpl<_LongitudeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LongitudeChanged&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode => Object.hash(runtimeType,longitude);

@override
String toString() {
  return 'AddCaseEvent.longitudeChanged(longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$LongitudeChangedCopyWith<$Res> implements $AddCaseEventCopyWith<$Res> {
  factory _$LongitudeChangedCopyWith(_LongitudeChanged value, $Res Function(_LongitudeChanged) _then) = __$LongitudeChangedCopyWithImpl;
@useResult
$Res call({
 double longitude
});




}
/// @nodoc
class __$LongitudeChangedCopyWithImpl<$Res>
    implements _$LongitudeChangedCopyWith<$Res> {
  __$LongitudeChangedCopyWithImpl(this._self, this._then);

  final _LongitudeChanged _self;
  final $Res Function(_LongitudeChanged) _then;

/// Create a copy of AddCaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? longitude = null,}) {
  return _then(_LongitudeChanged(
null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _Submit implements AddCaseEvent {
  const _Submit();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddCaseEvent.submit()';
}


}




/// @nodoc
mixin _$AddCaseState {

 String get condition; String get regionCode; double get latitude; double get longitude; AddCaseStatus get status; String? get error;
/// Create a copy of AddCaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddCaseStateCopyWith<AddCaseState> get copyWith => _$AddCaseStateCopyWithImpl<AddCaseState>(this as AddCaseState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCaseState&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.regionCode, regionCode) || other.regionCode == regionCode)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,condition,regionCode,latitude,longitude,status,error);

@override
String toString() {
  return 'AddCaseState(condition: $condition, regionCode: $regionCode, latitude: $latitude, longitude: $longitude, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class $AddCaseStateCopyWith<$Res>  {
  factory $AddCaseStateCopyWith(AddCaseState value, $Res Function(AddCaseState) _then) = _$AddCaseStateCopyWithImpl;
@useResult
$Res call({
 String condition, String regionCode, double latitude, double longitude, AddCaseStatus status, String? error
});




}
/// @nodoc
class _$AddCaseStateCopyWithImpl<$Res>
    implements $AddCaseStateCopyWith<$Res> {
  _$AddCaseStateCopyWithImpl(this._self, this._then);

  final AddCaseState _self;
  final $Res Function(AddCaseState) _then;

/// Create a copy of AddCaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? condition = null,Object? regionCode = null,Object? latitude = null,Object? longitude = null,Object? status = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,regionCode: null == regionCode ? _self.regionCode : regionCode // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddCaseStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddCaseState].
extension AddCaseStatePatterns on AddCaseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddCaseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddCaseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddCaseState value)  $default,){
final _that = this;
switch (_that) {
case _AddCaseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddCaseState value)?  $default,){
final _that = this;
switch (_that) {
case _AddCaseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String condition,  String regionCode,  double latitude,  double longitude,  AddCaseStatus status,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddCaseState() when $default != null:
return $default(_that.condition,_that.regionCode,_that.latitude,_that.longitude,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String condition,  String regionCode,  double latitude,  double longitude,  AddCaseStatus status,  String? error)  $default,) {final _that = this;
switch (_that) {
case _AddCaseState():
return $default(_that.condition,_that.regionCode,_that.latitude,_that.longitude,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String condition,  String regionCode,  double latitude,  double longitude,  AddCaseStatus status,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _AddCaseState() when $default != null:
return $default(_that.condition,_that.regionCode,_that.latitude,_that.longitude,_that.status,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _AddCaseState implements AddCaseState {
  const _AddCaseState({this.condition = '', this.regionCode = '', this.latitude = 0.0, this.longitude = 0.0, this.status = AddCaseStatus.initial, this.error = null});
  

@override@JsonKey() final  String condition;
@override@JsonKey() final  String regionCode;
@override@JsonKey() final  double latitude;
@override@JsonKey() final  double longitude;
@override@JsonKey() final  AddCaseStatus status;
@override@JsonKey() final  String? error;

/// Create a copy of AddCaseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddCaseStateCopyWith<_AddCaseState> get copyWith => __$AddCaseStateCopyWithImpl<_AddCaseState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddCaseState&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.regionCode, regionCode) || other.regionCode == regionCode)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,condition,regionCode,latitude,longitude,status,error);

@override
String toString() {
  return 'AddCaseState(condition: $condition, regionCode: $regionCode, latitude: $latitude, longitude: $longitude, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AddCaseStateCopyWith<$Res> implements $AddCaseStateCopyWith<$Res> {
  factory _$AddCaseStateCopyWith(_AddCaseState value, $Res Function(_AddCaseState) _then) = __$AddCaseStateCopyWithImpl;
@override @useResult
$Res call({
 String condition, String regionCode, double latitude, double longitude, AddCaseStatus status, String? error
});




}
/// @nodoc
class __$AddCaseStateCopyWithImpl<$Res>
    implements _$AddCaseStateCopyWith<$Res> {
  __$AddCaseStateCopyWithImpl(this._self, this._then);

  final _AddCaseState _self;
  final $Res Function(_AddCaseState) _then;

/// Create a copy of AddCaseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? condition = null,Object? regionCode = null,Object? latitude = null,Object? longitude = null,Object? status = null,Object? error = freezed,}) {
  return _then(_AddCaseState(
condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,regionCode: null == regionCode ? _self.regionCode : regionCode // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddCaseStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
