// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FoodLog {

 String get id; String get clientId; DateTime get logDate; MealType get meal; String get label; String get servingLabel; double get grams; double get kcal; double get proteinG; double get carbsG; double get fatG; String get source;/// The `foods` row this was logged from; null for quick add and AI scan.
 String? get foodId;/// `meal-photos` object path (`<uid>/<file>`), only if the user attached it.
 String? get photoPath;
/// Create a copy of FoodLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodLogCopyWith<FoodLog> get copyWith => _$FoodLogCopyWithImpl<FoodLog>(this as FoodLog, _$identity);

  /// Serializes this FoodLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodLog&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.logDate, _this.logDate) || other.logDate == _this.logDate)&&(identical(other.meal, _this.meal) || other.meal == _this.meal)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.servingLabel, _this.servingLabel) || other.servingLabel == _this.servingLabel)&&(identical(other.grams, _this.grams) || other.grams == _this.grams)&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.foodId, _this.foodId) || other.foodId == _this.foodId)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodLog;
  return Object.hash(runtimeType,_this.id,_this.clientId,_this.logDate,_this.meal,_this.label,_this.servingLabel,_this.grams,_this.kcal,_this.proteinG,_this.carbsG,_this.fatG,_this.source,_this.foodId,_this.photoPath);
}

@override
String toString() {
  final _this = this as FoodLog;
  return 'FoodLog(id: ${_this.id}, clientId: ${_this.clientId}, logDate: ${_this.logDate}, meal: ${_this.meal}, label: ${_this.label}, servingLabel: ${_this.servingLabel}, grams: ${_this.grams}, kcal: ${_this.kcal}, proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG}, source: ${_this.source}, foodId: ${_this.foodId}, photoPath: ${_this.photoPath})';
}


}

/// @nodoc
abstract mixin class $FoodLogCopyWith<$Res>  {
  factory $FoodLogCopyWith(FoodLog value, $Res Function(FoodLog) _then) = _$FoodLogCopyWithImpl;
@useResult
$Res call({
 String id, String clientId, DateTime logDate, MealType meal, String label, String servingLabel, double grams, double kcal, double proteinG, double carbsG, double fatG, String source, String? foodId, String? photoPath
});




}
/// @nodoc
class _$FoodLogCopyWithImpl<$Res>
    implements $FoodLogCopyWith<$Res> {
  _$FoodLogCopyWithImpl(this._self, this._then);

  final FoodLog _self;
  final $Res Function(FoodLog) _then;

/// Create a copy of FoodLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? clientId = null,Object? logDate = null,Object? meal = null,Object? label = null,Object? servingLabel = null,Object? grams = null,Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? source = null,Object? foodId = freezed,Object? photoPath = freezed,}) {
  return _then(FoodLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,logDate: null == logDate ? _self.logDate : logDate // ignore: cast_nullable_to_non_nullable
as DateTime,meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as MealType,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,servingLabel: null == servingLabel ? _self.servingLabel : servingLabel // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,foodId: freezed == foodId ? _self.foodId : foodId // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodLog].
extension FoodLogPatterns on FoodLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodLog value)  $default,){
final _that = this;
switch (_that) {
case _FoodLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodLog value)?  $default,){
final _that = this;
switch (_that) {
case _FoodLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String clientId,  DateTime logDate,  MealType meal,  String label,  String servingLabel,  double grams,  double kcal,  double proteinG,  double carbsG,  double fatG,  String source,  String? foodId,  String? photoPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodLog() when $default != null:
return $default(_that.id,_that.clientId,_that.logDate,_that.meal,_that.label,_that.servingLabel,_that.grams,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG,_that.source,_that.foodId,_that.photoPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String clientId,  DateTime logDate,  MealType meal,  String label,  String servingLabel,  double grams,  double kcal,  double proteinG,  double carbsG,  double fatG,  String source,  String? foodId,  String? photoPath)  $default,) {final _that = this;
switch (_that) {
case _FoodLog():
return $default(_that.id,_that.clientId,_that.logDate,_that.meal,_that.label,_that.servingLabel,_that.grams,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG,_that.source,_that.foodId,_that.photoPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String clientId,  DateTime logDate,  MealType meal,  String label,  String servingLabel,  double grams,  double kcal,  double proteinG,  double carbsG,  double fatG,  String source,  String? foodId,  String? photoPath)?  $default,) {final _that = this;
switch (_that) {
case _FoodLog() when $default != null:
return $default(_that.id,_that.clientId,_that.logDate,_that.meal,_that.label,_that.servingLabel,_that.grams,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG,_that.source,_that.foodId,_that.photoPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodLog implements FoodLog {
  const _FoodLog({required this.id, required this.clientId, required this.logDate, required this.meal, required this.label, required this.servingLabel, required this.grams, required this.kcal, required this.proteinG, required this.carbsG, required this.fatG, this.source = 'manual', this.foodId, this.photoPath});
  factory _FoodLog.fromJson(Map<String, dynamic> json) => _$FoodLogFromJson(json);

@override final  String id;
@override final  String clientId;
@override final  DateTime logDate;
@override final  MealType meal;
@override final  String label;
@override final  String servingLabel;
@override final  double grams;
@override final  double kcal;
@override final  double proteinG;
@override final  double carbsG;
@override final  double fatG;
@override@JsonKey() final  String source;
/// The `foods` row this was logged from; null for quick add and AI scan.
@override final  String? foodId;
/// `meal-photos` object path (`<uid>/<file>`), only if the user attached it.
@override final  String? photoPath;

/// Create a copy of FoodLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodLogCopyWith<_FoodLog> get copyWith => __$FoodLogCopyWithImpl<_FoodLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodLogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodLog&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.logDate, logDate) || other.logDate == logDate)&&(identical(other.meal, meal) || other.meal == meal)&&(identical(other.label, label) || other.label == label)&&(identical(other.servingLabel, servingLabel) || other.servingLabel == servingLabel)&&(identical(other.grams, grams) || other.grams == grams)&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG)&&(identical(other.source, source) || other.source == source)&&(identical(other.foodId, foodId) || other.foodId == foodId)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,clientId,logDate,meal,label,servingLabel,grams,kcal,proteinG,carbsG,fatG,source,foodId,photoPath);
}

@override
String toString() {
    return 'FoodLog(id: $id, clientId: $clientId, logDate: $logDate, meal: $meal, label: $label, servingLabel: $servingLabel, grams: $grams, kcal: $kcal, proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG, source: $source, foodId: $foodId, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class _$FoodLogCopyWith<$Res> implements $FoodLogCopyWith<$Res> {
  factory _$FoodLogCopyWith(_FoodLog value, $Res Function(_FoodLog) _then) = __$FoodLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String clientId, DateTime logDate, MealType meal, String label, String servingLabel, double grams, double kcal, double proteinG, double carbsG, double fatG, String source, String? foodId, String? photoPath
});




}
/// @nodoc
class __$FoodLogCopyWithImpl<$Res>
    implements _$FoodLogCopyWith<$Res> {
  __$FoodLogCopyWithImpl(this._self, this._then);

  final _FoodLog _self;
  final $Res Function(_FoodLog) _then;

/// Create a copy of FoodLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? clientId = null,Object? logDate = null,Object? meal = null,Object? label = null,Object? servingLabel = null,Object? grams = null,Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? source = null,Object? foodId = freezed,Object? photoPath = freezed,}) {
  return _then(_FoodLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,logDate: null == logDate ? _self.logDate : logDate // ignore: cast_nullable_to_non_nullable
as DateTime,meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as MealType,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,servingLabel: null == servingLabel ? _self.servingLabel : servingLabel // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,foodId: freezed == foodId ? _self.foodId : foodId // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
