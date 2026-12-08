// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TodayData {

 DateTime get date; int get streakDays; int get waterGlasses; int get waterGoal; List<FoodLog> get logs;/// kcal of the days before today, yesterday first; null = nothing logged.
 List<double?> get recentDaysKcal;/// Logs from the [repeatDays] days before today, for "repeat a meal".
 List<FoodLog> get recentLogs;
/// Create a copy of TodayData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayDataCopyWith<TodayData> get copyWith => _$TodayDataCopyWithImpl<TodayData>(this as TodayData, _$identity);

  /// Serializes this TodayData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodayData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayData&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&(identical(other.waterGlasses, _this.waterGlasses) || other.waterGlasses == _this.waterGlasses)&&(identical(other.waterGoal, _this.waterGoal) || other.waterGoal == _this.waterGoal)&&const DeepCollectionEquality().equals(other.logs, _this.logs)&&const DeepCollectionEquality().equals(other.recentDaysKcal, _this.recentDaysKcal)&&const DeepCollectionEquality().equals(other.recentLogs, _this.recentLogs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodayData;
  return Object.hash(runtimeType,_this.date,_this.streakDays,_this.waterGlasses,_this.waterGoal,const DeepCollectionEquality().hash(_this.logs),const DeepCollectionEquality().hash(_this.recentDaysKcal),const DeepCollectionEquality().hash(_this.recentLogs));
}

@override
String toString() {
  final _this = this as TodayData;
  return 'TodayData(date: ${_this.date}, streakDays: ${_this.streakDays}, waterGlasses: ${_this.waterGlasses}, waterGoal: ${_this.waterGoal}, logs: ${_this.logs}, recentDaysKcal: ${_this.recentDaysKcal}, recentLogs: ${_this.recentLogs})';
}


}

/// @nodoc
abstract mixin class $TodayDataCopyWith<$Res>  {
  factory $TodayDataCopyWith(TodayData value, $Res Function(TodayData) _then) = _$TodayDataCopyWithImpl;
@useResult
$Res call({
 DateTime date, int streakDays, int waterGlasses, int waterGoal, List<FoodLog> logs, List<double?> recentDaysKcal, List<FoodLog> recentLogs
});




}
/// @nodoc
class _$TodayDataCopyWithImpl<$Res>
    implements $TodayDataCopyWith<$Res> {
  _$TodayDataCopyWithImpl(this._self, this._then);

  final TodayData _self;
  final $Res Function(TodayData) _then;

/// Create a copy of TodayData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? streakDays = null,Object? waterGlasses = null,Object? waterGoal = null,Object? logs = null,Object? recentDaysKcal = null,Object? recentLogs = null,}) {
  return _then(TodayData(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,waterGlasses: null == waterGlasses ? _self.waterGlasses : waterGlasses // ignore: cast_nullable_to_non_nullable
as int,waterGoal: null == waterGoal ? _self.waterGoal : waterGoal // ignore: cast_nullable_to_non_nullable
as int,logs: null == logs ? _self.logs : logs // ignore: cast_nullable_to_non_nullable
as List<FoodLog>,recentDaysKcal: null == recentDaysKcal ? _self.recentDaysKcal : recentDaysKcal // ignore: cast_nullable_to_non_nullable
as List<double?>,recentLogs: null == recentLogs ? _self.recentLogs : recentLogs // ignore: cast_nullable_to_non_nullable
as List<FoodLog>,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayData].
extension TodayDataPatterns on TodayData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayData value)  $default,){
final _that = this;
switch (_that) {
case _TodayData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayData value)?  $default,){
final _that = this;
switch (_that) {
case _TodayData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int streakDays,  int waterGlasses,  int waterGoal,  List<FoodLog> logs,  List<double?> recentDaysKcal,  List<FoodLog> recentLogs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayData() when $default != null:
return $default(_that.date,_that.streakDays,_that.waterGlasses,_that.waterGoal,_that.logs,_that.recentDaysKcal,_that.recentLogs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int streakDays,  int waterGlasses,  int waterGoal,  List<FoodLog> logs,  List<double?> recentDaysKcal,  List<FoodLog> recentLogs)  $default,) {final _that = this;
switch (_that) {
case _TodayData():
return $default(_that.date,_that.streakDays,_that.waterGlasses,_that.waterGoal,_that.logs,_that.recentDaysKcal,_that.recentLogs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int streakDays,  int waterGlasses,  int waterGoal,  List<FoodLog> logs,  List<double?> recentDaysKcal,  List<FoodLog> recentLogs)?  $default,) {final _that = this;
switch (_that) {
case _TodayData() when $default != null:
return $default(_that.date,_that.streakDays,_that.waterGlasses,_that.waterGoal,_that.logs,_that.recentDaysKcal,_that.recentLogs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodayData implements TodayData {
  const _TodayData({required this.date, required this.streakDays, required this.waterGlasses, required this.waterGoal, required  List<FoodLog> logs,  List<double?> recentDaysKcal = const <double?>[],  List<FoodLog> recentLogs = const <FoodLog>[]}): _logs = logs,_recentDaysKcal = recentDaysKcal,_recentLogs = recentLogs;
  factory _TodayData.fromJson(Map<String, dynamic> json) => _$TodayDataFromJson(json);

@override final  DateTime date;
@override final  int streakDays;
@override final  int waterGlasses;
@override final  int waterGoal;
 final  List<FoodLog> _logs;
@override List<FoodLog> get logs {
  if (_logs is EqualUnmodifiableListView) return _logs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_logs);
}

/// kcal of the days before today, yesterday first; null = nothing logged.
 final  List<double?> _recentDaysKcal;
/// kcal of the days before today, yesterday first; null = nothing logged.
@override@JsonKey() List<double?> get recentDaysKcal {
  if (_recentDaysKcal is EqualUnmodifiableListView) return _recentDaysKcal;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentDaysKcal);
}

/// Logs from the [repeatDays] days before today, for "repeat a meal".
 final  List<FoodLog> _recentLogs;
/// Logs from the [repeatDays] days before today, for "repeat a meal".
@override@JsonKey() List<FoodLog> get recentLogs {
  if (_recentLogs is EqualUnmodifiableListView) return _recentLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentLogs);
}


/// Create a copy of TodayData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayDataCopyWith<_TodayData> get copyWith => __$TodayDataCopyWithImpl<_TodayData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodayDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayData&&(identical(other.date, date) || other.date == date)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.waterGlasses, waterGlasses) || other.waterGlasses == waterGlasses)&&(identical(other.waterGoal, waterGoal) || other.waterGoal == waterGoal)&&const DeepCollectionEquality().equals(other.logs, _logs)&&const DeepCollectionEquality().equals(other.recentDaysKcal, _recentDaysKcal)&&const DeepCollectionEquality().equals(other.recentLogs, _recentLogs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,streakDays,waterGlasses,waterGoal,const DeepCollectionEquality().hash(_logs),const DeepCollectionEquality().hash(_recentDaysKcal),const DeepCollectionEquality().hash(_recentLogs));
}

@override
String toString() {
    return 'TodayData(date: $date, streakDays: $streakDays, waterGlasses: $waterGlasses, waterGoal: $waterGoal, logs: $logs, recentDaysKcal: $recentDaysKcal, recentLogs: $recentLogs)';
}


}

/// @nodoc
abstract mixin class _$TodayDataCopyWith<$Res> implements $TodayDataCopyWith<$Res> {
  factory _$TodayDataCopyWith(_TodayData value, $Res Function(_TodayData) _then) = __$TodayDataCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int streakDays, int waterGlasses, int waterGoal, List<FoodLog> logs, List<double?> recentDaysKcal, List<FoodLog> recentLogs
});




}
/// @nodoc
class __$TodayDataCopyWithImpl<$Res>
    implements _$TodayDataCopyWith<$Res> {
  __$TodayDataCopyWithImpl(this._self, this._then);

  final _TodayData _self;
  final $Res Function(_TodayData) _then;

/// Create a copy of TodayData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? streakDays = null,Object? waterGlasses = null,Object? waterGoal = null,Object? logs = null,Object? recentDaysKcal = null,Object? recentLogs = null,}) {
  return _then(_TodayData(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,waterGlasses: null == waterGlasses ? _self.waterGlasses : waterGlasses // ignore: cast_nullable_to_non_nullable
as int,waterGoal: null == waterGoal ? _self.waterGoal : waterGoal // ignore: cast_nullable_to_non_nullable
as int,logs: null == logs ? _self._logs : logs // ignore: cast_nullable_to_non_nullable
as List<FoodLog>,recentDaysKcal: null == recentDaysKcal ? _self._recentDaysKcal : recentDaysKcal // ignore: cast_nullable_to_non_nullable
as List<double?>,recentLogs: null == recentLogs ? _self._recentLogs : recentLogs // ignore: cast_nullable_to_non_nullable
as List<FoodLog>,
  ));
}


}

// dart format on
