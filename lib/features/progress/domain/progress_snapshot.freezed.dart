// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DayBar {

 String get label; double get kcal; bool get overGoal; bool get isToday;
/// Create a copy of DayBar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayBarCopyWith<DayBar> get copyWith => _$DayBarCopyWithImpl<DayBar>(this as DayBar, _$identity);

  /// Serializes this DayBar to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DayBar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayBar&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.overGoal, _this.overGoal) || other.overGoal == _this.overGoal)&&(identical(other.isToday, _this.isToday) || other.isToday == _this.isToday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DayBar;
  return Object.hash(runtimeType,_this.label,_this.kcal,_this.overGoal,_this.isToday);
}

@override
String toString() {
  final _this = this as DayBar;
  return 'DayBar(label: ${_this.label}, kcal: ${_this.kcal}, overGoal: ${_this.overGoal}, isToday: ${_this.isToday})';
}


}

/// @nodoc
abstract mixin class $DayBarCopyWith<$Res>  {
  factory $DayBarCopyWith(DayBar value, $Res Function(DayBar) _then) = _$DayBarCopyWithImpl;
@useResult
$Res call({
 String label, double kcal, bool overGoal, bool isToday
});




}
/// @nodoc
class _$DayBarCopyWithImpl<$Res>
    implements $DayBarCopyWith<$Res> {
  _$DayBarCopyWithImpl(this._self, this._then);

  final DayBar _self;
  final $Res Function(DayBar) _then;

/// Create a copy of DayBar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? kcal = null,Object? overGoal = null,Object? isToday = null,}) {
  return _then(DayBar(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,overGoal: null == overGoal ? _self.overGoal : overGoal // ignore: cast_nullable_to_non_nullable
as bool,isToday: null == isToday ? _self.isToday : isToday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DayBar].
extension DayBarPatterns on DayBar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayBar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayBar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayBar value)  $default,){
final _that = this;
switch (_that) {
case _DayBar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayBar value)?  $default,){
final _that = this;
switch (_that) {
case _DayBar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  double kcal,  bool overGoal,  bool isToday)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayBar() when $default != null:
return $default(_that.label,_that.kcal,_that.overGoal,_that.isToday);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  double kcal,  bool overGoal,  bool isToday)  $default,) {final _that = this;
switch (_that) {
case _DayBar():
return $default(_that.label,_that.kcal,_that.overGoal,_that.isToday);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  double kcal,  bool overGoal,  bool isToday)?  $default,) {final _that = this;
switch (_that) {
case _DayBar() when $default != null:
return $default(_that.label,_that.kcal,_that.overGoal,_that.isToday);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DayBar implements DayBar {
  const _DayBar({required this.label, required this.kcal, required this.overGoal, required this.isToday});
  factory _DayBar.fromJson(Map<String, dynamic> json) => _$DayBarFromJson(json);

@override final  String label;
@override final  double kcal;
@override final  bool overGoal;
@override final  bool isToday;

/// Create a copy of DayBar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayBarCopyWith<_DayBar> get copyWith => __$DayBarCopyWithImpl<_DayBar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayBarToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayBar&&(identical(other.label, label) || other.label == label)&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.overGoal, overGoal) || other.overGoal == overGoal)&&(identical(other.isToday, isToday) || other.isToday == isToday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,kcal,overGoal,isToday);
}

@override
String toString() {
    return 'DayBar(label: $label, kcal: $kcal, overGoal: $overGoal, isToday: $isToday)';
}


}

/// @nodoc
abstract mixin class _$DayBarCopyWith<$Res> implements $DayBarCopyWith<$Res> {
  factory _$DayBarCopyWith(_DayBar value, $Res Function(_DayBar) _then) = __$DayBarCopyWithImpl;
@override @useResult
$Res call({
 String label, double kcal, bool overGoal, bool isToday
});




}
/// @nodoc
class __$DayBarCopyWithImpl<$Res>
    implements _$DayBarCopyWith<$Res> {
  __$DayBarCopyWithImpl(this._self, this._then);

  final _DayBar _self;
  final $Res Function(_DayBar) _then;

/// Create a copy of DayBar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? kcal = null,Object? overGoal = null,Object? isToday = null,}) {
  return _then(_DayBar(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,overGoal: null == overGoal ? _self.overGoal : overGoal // ignore: cast_nullable_to_non_nullable
as bool,isToday: null == isToday ? _self.isToday : isToday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ProgressSnapshot {

 int get adherencePercent; int get avgKcal; int get avgProtein; double get weightKg; String get weightDeltaLabel; int get kcalGoal; List<double> get weightSeries; List<double> get weightAverage; List<DayBar> get days;
/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressSnapshotCopyWith<ProgressSnapshot> get copyWith => _$ProgressSnapshotCopyWithImpl<ProgressSnapshot>(this as ProgressSnapshot, _$identity);

  /// Serializes this ProgressSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProgressSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressSnapshot&&(identical(other.adherencePercent, _this.adherencePercent) || other.adherencePercent == _this.adherencePercent)&&(identical(other.avgKcal, _this.avgKcal) || other.avgKcal == _this.avgKcal)&&(identical(other.avgProtein, _this.avgProtein) || other.avgProtein == _this.avgProtein)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.weightDeltaLabel, _this.weightDeltaLabel) || other.weightDeltaLabel == _this.weightDeltaLabel)&&(identical(other.kcalGoal, _this.kcalGoal) || other.kcalGoal == _this.kcalGoal)&&const DeepCollectionEquality().equals(other.weightSeries, _this.weightSeries)&&const DeepCollectionEquality().equals(other.weightAverage, _this.weightAverage)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProgressSnapshot;
  return Object.hash(runtimeType,_this.adherencePercent,_this.avgKcal,_this.avgProtein,_this.weightKg,_this.weightDeltaLabel,_this.kcalGoal,const DeepCollectionEquality().hash(_this.weightSeries),const DeepCollectionEquality().hash(_this.weightAverage),const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as ProgressSnapshot;
  return 'ProgressSnapshot(adherencePercent: ${_this.adherencePercent}, avgKcal: ${_this.avgKcal}, avgProtein: ${_this.avgProtein}, weightKg: ${_this.weightKg}, weightDeltaLabel: ${_this.weightDeltaLabel}, kcalGoal: ${_this.kcalGoal}, weightSeries: ${_this.weightSeries}, weightAverage: ${_this.weightAverage}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $ProgressSnapshotCopyWith<$Res>  {
  factory $ProgressSnapshotCopyWith(ProgressSnapshot value, $Res Function(ProgressSnapshot) _then) = _$ProgressSnapshotCopyWithImpl;
@useResult
$Res call({
 int adherencePercent, int avgKcal, int avgProtein, double weightKg, String weightDeltaLabel, int kcalGoal, List<double> weightSeries, List<double> weightAverage, List<DayBar> days
});




}
/// @nodoc
class _$ProgressSnapshotCopyWithImpl<$Res>
    implements $ProgressSnapshotCopyWith<$Res> {
  _$ProgressSnapshotCopyWithImpl(this._self, this._then);

  final ProgressSnapshot _self;
  final $Res Function(ProgressSnapshot) _then;

/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? adherencePercent = null,Object? avgKcal = null,Object? avgProtein = null,Object? weightKg = null,Object? weightDeltaLabel = null,Object? kcalGoal = null,Object? weightSeries = null,Object? weightAverage = null,Object? days = null,}) {
  return _then(ProgressSnapshot(
adherencePercent: null == adherencePercent ? _self.adherencePercent : adherencePercent // ignore: cast_nullable_to_non_nullable
as int,avgKcal: null == avgKcal ? _self.avgKcal : avgKcal // ignore: cast_nullable_to_non_nullable
as int,avgProtein: null == avgProtein ? _self.avgProtein : avgProtein // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,weightDeltaLabel: null == weightDeltaLabel ? _self.weightDeltaLabel : weightDeltaLabel // ignore: cast_nullable_to_non_nullable
as String,kcalGoal: null == kcalGoal ? _self.kcalGoal : kcalGoal // ignore: cast_nullable_to_non_nullable
as int,weightSeries: null == weightSeries ? _self.weightSeries : weightSeries // ignore: cast_nullable_to_non_nullable
as List<double>,weightAverage: null == weightAverage ? _self.weightAverage : weightAverage // ignore: cast_nullable_to_non_nullable
as List<double>,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DayBar>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressSnapshot].
extension ProgressSnapshotPatterns on ProgressSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _ProgressSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int adherencePercent,  int avgKcal,  int avgProtein,  double weightKg,  String weightDeltaLabel,  int kcalGoal,  List<double> weightSeries,  List<double> weightAverage,  List<DayBar> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
return $default(_that.adherencePercent,_that.avgKcal,_that.avgProtein,_that.weightKg,_that.weightDeltaLabel,_that.kcalGoal,_that.weightSeries,_that.weightAverage,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int adherencePercent,  int avgKcal,  int avgProtein,  double weightKg,  String weightDeltaLabel,  int kcalGoal,  List<double> weightSeries,  List<double> weightAverage,  List<DayBar> days)  $default,) {final _that = this;
switch (_that) {
case _ProgressSnapshot():
return $default(_that.adherencePercent,_that.avgKcal,_that.avgProtein,_that.weightKg,_that.weightDeltaLabel,_that.kcalGoal,_that.weightSeries,_that.weightAverage,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int adherencePercent,  int avgKcal,  int avgProtein,  double weightKg,  String weightDeltaLabel,  int kcalGoal,  List<double> weightSeries,  List<double> weightAverage,  List<DayBar> days)?  $default,) {final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
return $default(_that.adherencePercent,_that.avgKcal,_that.avgProtein,_that.weightKg,_that.weightDeltaLabel,_that.kcalGoal,_that.weightSeries,_that.weightAverage,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressSnapshot implements ProgressSnapshot {
  const _ProgressSnapshot({required this.adherencePercent, required this.avgKcal, required this.avgProtein, required this.weightKg, required this.weightDeltaLabel, required this.kcalGoal, required  List<double> weightSeries, required  List<double> weightAverage, required  List<DayBar> days}): _weightSeries = weightSeries,_weightAverage = weightAverage,_days = days;
  factory _ProgressSnapshot.fromJson(Map<String, dynamic> json) => _$ProgressSnapshotFromJson(json);

@override final  int adherencePercent;
@override final  int avgKcal;
@override final  int avgProtein;
@override final  double weightKg;
@override final  String weightDeltaLabel;
@override final  int kcalGoal;
 final  List<double> _weightSeries;
@override List<double> get weightSeries {
  if (_weightSeries is EqualUnmodifiableListView) return _weightSeries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weightSeries);
}

 final  List<double> _weightAverage;
@override List<double> get weightAverage {
  if (_weightAverage is EqualUnmodifiableListView) return _weightAverage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weightAverage);
}

 final  List<DayBar> _days;
@override List<DayBar> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressSnapshotCopyWith<_ProgressSnapshot> get copyWith => __$ProgressSnapshotCopyWithImpl<_ProgressSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressSnapshot&&(identical(other.adherencePercent, adherencePercent) || other.adherencePercent == adherencePercent)&&(identical(other.avgKcal, avgKcal) || other.avgKcal == avgKcal)&&(identical(other.avgProtein, avgProtein) || other.avgProtein == avgProtein)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.weightDeltaLabel, weightDeltaLabel) || other.weightDeltaLabel == weightDeltaLabel)&&(identical(other.kcalGoal, kcalGoal) || other.kcalGoal == kcalGoal)&&const DeepCollectionEquality().equals(other.weightSeries, _weightSeries)&&const DeepCollectionEquality().equals(other.weightAverage, _weightAverage)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,adherencePercent,avgKcal,avgProtein,weightKg,weightDeltaLabel,kcalGoal,const DeepCollectionEquality().hash(_weightSeries),const DeepCollectionEquality().hash(_weightAverage),const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'ProgressSnapshot(adherencePercent: $adherencePercent, avgKcal: $avgKcal, avgProtein: $avgProtein, weightKg: $weightKg, weightDeltaLabel: $weightDeltaLabel, kcalGoal: $kcalGoal, weightSeries: $weightSeries, weightAverage: $weightAverage, days: $days)';
}


}

/// @nodoc
abstract mixin class _$ProgressSnapshotCopyWith<$Res> implements $ProgressSnapshotCopyWith<$Res> {
  factory _$ProgressSnapshotCopyWith(_ProgressSnapshot value, $Res Function(_ProgressSnapshot) _then) = __$ProgressSnapshotCopyWithImpl;
@override @useResult
$Res call({
 int adherencePercent, int avgKcal, int avgProtein, double weightKg, String weightDeltaLabel, int kcalGoal, List<double> weightSeries, List<double> weightAverage, List<DayBar> days
});




}
/// @nodoc
class __$ProgressSnapshotCopyWithImpl<$Res>
    implements _$ProgressSnapshotCopyWith<$Res> {
  __$ProgressSnapshotCopyWithImpl(this._self, this._then);

  final _ProgressSnapshot _self;
  final $Res Function(_ProgressSnapshot) _then;

/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? adherencePercent = null,Object? avgKcal = null,Object? avgProtein = null,Object? weightKg = null,Object? weightDeltaLabel = null,Object? kcalGoal = null,Object? weightSeries = null,Object? weightAverage = null,Object? days = null,}) {
  return _then(_ProgressSnapshot(
adherencePercent: null == adherencePercent ? _self.adherencePercent : adherencePercent // ignore: cast_nullable_to_non_nullable
as int,avgKcal: null == avgKcal ? _self.avgKcal : avgKcal // ignore: cast_nullable_to_non_nullable
as int,avgProtein: null == avgProtein ? _self.avgProtein : avgProtein // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,weightDeltaLabel: null == weightDeltaLabel ? _self.weightDeltaLabel : weightDeltaLabel // ignore: cast_nullable_to_non_nullable
as String,kcalGoal: null == kcalGoal ? _self.kcalGoal : kcalGoal // ignore: cast_nullable_to_non_nullable
as int,weightSeries: null == weightSeries ? _self._weightSeries : weightSeries // ignore: cast_nullable_to_non_nullable
as List<double>,weightAverage: null == weightAverage ? _self._weightAverage : weightAverage // ignore: cast_nullable_to_non_nullable
as List<double>,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DayBar>,
  ));
}


}

// dart format on
