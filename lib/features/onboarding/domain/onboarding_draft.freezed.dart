// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingDraft {

 int get step; String get name; Sex get sex; int get ageYears; double get heightCm; double get weightKg; ActivityLevel get activity; Goal get goal;
/// Create a copy of OnboardingDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingDraftCopyWith<OnboardingDraft> get copyWith => _$OnboardingDraftCopyWithImpl<OnboardingDraft>(this as OnboardingDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingDraft&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sex, _this.sex) || other.sex == _this.sex)&&(identical(other.ageYears, _this.ageYears) || other.ageYears == _this.ageYears)&&(identical(other.heightCm, _this.heightCm) || other.heightCm == _this.heightCm)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.activity, _this.activity) || other.activity == _this.activity)&&(identical(other.goal, _this.goal) || other.goal == _this.goal));
}


@override
int get hashCode {
  final _this = this as OnboardingDraft;
  return Object.hash(runtimeType,_this.step,_this.name,_this.sex,_this.ageYears,_this.heightCm,_this.weightKg,_this.activity,_this.goal);
}

@override
String toString() {
  final _this = this as OnboardingDraft;
  return 'OnboardingDraft(step: ${_this.step}, name: ${_this.name}, sex: ${_this.sex}, ageYears: ${_this.ageYears}, heightCm: ${_this.heightCm}, weightKg: ${_this.weightKg}, activity: ${_this.activity}, goal: ${_this.goal})';
}


}

/// @nodoc
abstract mixin class $OnboardingDraftCopyWith<$Res>  {
  factory $OnboardingDraftCopyWith(OnboardingDraft value, $Res Function(OnboardingDraft) _then) = _$OnboardingDraftCopyWithImpl;
@useResult
$Res call({
 int step, String name, Sex sex, int ageYears, double heightCm, double weightKg, ActivityLevel activity, Goal goal
});




}
/// @nodoc
class _$OnboardingDraftCopyWithImpl<$Res>
    implements $OnboardingDraftCopyWith<$Res> {
  _$OnboardingDraftCopyWithImpl(this._self, this._then);

  final OnboardingDraft _self;
  final $Res Function(OnboardingDraft) _then;

/// Create a copy of OnboardingDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? name = null,Object? sex = null,Object? ageYears = null,Object? heightCm = null,Object? weightKg = null,Object? activity = null,Object? goal = null,}) {
  return _then(OnboardingDraft(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sex: null == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as Sex,ageYears: null == ageYears ? _self.ageYears : ageYears // ignore: cast_nullable_to_non_nullable
as int,heightCm: null == heightCm ? _self.heightCm : heightCm // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityLevel,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as Goal,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingDraft].
extension OnboardingDraftPatterns on OnboardingDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingDraft value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingDraft value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int step,  String name,  Sex sex,  int ageYears,  double heightCm,  double weightKg,  ActivityLevel activity,  Goal goal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingDraft() when $default != null:
return $default(_that.step,_that.name,_that.sex,_that.ageYears,_that.heightCm,_that.weightKg,_that.activity,_that.goal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int step,  String name,  Sex sex,  int ageYears,  double heightCm,  double weightKg,  ActivityLevel activity,  Goal goal)  $default,) {final _that = this;
switch (_that) {
case _OnboardingDraft():
return $default(_that.step,_that.name,_that.sex,_that.ageYears,_that.heightCm,_that.weightKg,_that.activity,_that.goal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int step,  String name,  Sex sex,  int ageYears,  double heightCm,  double weightKg,  ActivityLevel activity,  Goal goal)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingDraft() when $default != null:
return $default(_that.step,_that.name,_that.sex,_that.ageYears,_that.heightCm,_that.weightKg,_that.activity,_that.goal);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingDraft extends OnboardingDraft {
  const _OnboardingDraft({this.step = 0, this.name = 'Jayish', this.sex = Sex.male, this.ageYears = 28, this.heightCm = 175, this.weightKg = 74.6, this.activity = ActivityLevel.moderate, this.goal = Goal.lose}): super._();
  

@override@JsonKey() final  int step;
@override@JsonKey() final  String name;
@override@JsonKey() final  Sex sex;
@override@JsonKey() final  int ageYears;
@override@JsonKey() final  double heightCm;
@override@JsonKey() final  double weightKg;
@override@JsonKey() final  ActivityLevel activity;
@override@JsonKey() final  Goal goal;

/// Create a copy of OnboardingDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingDraftCopyWith<_OnboardingDraft> get copyWith => __$OnboardingDraftCopyWithImpl<_OnboardingDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingDraft&&(identical(other.step, step) || other.step == step)&&(identical(other.name, name) || other.name == name)&&(identical(other.sex, sex) || other.sex == sex)&&(identical(other.ageYears, ageYears) || other.ageYears == ageYears)&&(identical(other.heightCm, heightCm) || other.heightCm == heightCm)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.goal, goal) || other.goal == goal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,name,sex,ageYears,heightCm,weightKg,activity,goal);
}

@override
String toString() {
    return 'OnboardingDraft(step: $step, name: $name, sex: $sex, ageYears: $ageYears, heightCm: $heightCm, weightKg: $weightKg, activity: $activity, goal: $goal)';
}


}

/// @nodoc
abstract mixin class _$OnboardingDraftCopyWith<$Res> implements $OnboardingDraftCopyWith<$Res> {
  factory _$OnboardingDraftCopyWith(_OnboardingDraft value, $Res Function(_OnboardingDraft) _then) = __$OnboardingDraftCopyWithImpl;
@override @useResult
$Res call({
 int step, String name, Sex sex, int ageYears, double heightCm, double weightKg, ActivityLevel activity, Goal goal
});




}
/// @nodoc
class __$OnboardingDraftCopyWithImpl<$Res>
    implements _$OnboardingDraftCopyWith<$Res> {
  __$OnboardingDraftCopyWithImpl(this._self, this._then);

  final _OnboardingDraft _self;
  final $Res Function(_OnboardingDraft) _then;

/// Create a copy of OnboardingDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? name = null,Object? sex = null,Object? ageYears = null,Object? heightCm = null,Object? weightKg = null,Object? activity = null,Object? goal = null,}) {
  return _then(_OnboardingDraft(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sex: null == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as Sex,ageYears: null == ageYears ? _self.ageYears : ageYears // ignore: cast_nullable_to_non_nullable
as int,heightCm: null == heightCm ? _self.heightCm : heightCm // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityLevel,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as Goal,
  ));
}


}

// dart format on
