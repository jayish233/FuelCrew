// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_food_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddFoodState {

 MealType get meal; String get query; FoodTab get tab; List<FoodItem> get foods; String? get selectedId; String get servingLabel;/// Last search failure, shown as a toast by the sheet.
 String? get error;/// The food found by the barcode scanner, so its log gets `barcode`.
 String? get scannedFoodId;
/// Create a copy of AddFoodState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddFoodStateCopyWith<AddFoodState> get copyWith => _$AddFoodStateCopyWithImpl<AddFoodState>(this as AddFoodState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddFoodState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddFoodState&&(identical(other.meal, _this.meal) || other.meal == _this.meal)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.tab, _this.tab) || other.tab == _this.tab)&&const DeepCollectionEquality().equals(other.foods, _this.foods)&&(identical(other.selectedId, _this.selectedId) || other.selectedId == _this.selectedId)&&(identical(other.servingLabel, _this.servingLabel) || other.servingLabel == _this.servingLabel)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.scannedFoodId, _this.scannedFoodId) || other.scannedFoodId == _this.scannedFoodId));
}


@override
int get hashCode {
  final _this = this as AddFoodState;
  return Object.hash(runtimeType,_this.meal,_this.query,_this.tab,const DeepCollectionEquality().hash(_this.foods),_this.selectedId,_this.servingLabel,_this.error,_this.scannedFoodId);
}

@override
String toString() {
  final _this = this as AddFoodState;
  return 'AddFoodState(meal: ${_this.meal}, query: ${_this.query}, tab: ${_this.tab}, foods: ${_this.foods}, selectedId: ${_this.selectedId}, servingLabel: ${_this.servingLabel}, error: ${_this.error}, scannedFoodId: ${_this.scannedFoodId})';
}


}

/// @nodoc
abstract mixin class $AddFoodStateCopyWith<$Res>  {
  factory $AddFoodStateCopyWith(AddFoodState value, $Res Function(AddFoodState) _then) = _$AddFoodStateCopyWithImpl;
@useResult
$Res call({
 MealType meal, String query, FoodTab tab, List<FoodItem> foods, String? selectedId, String servingLabel, String? error, String? scannedFoodId
});




}
/// @nodoc
class _$AddFoodStateCopyWithImpl<$Res>
    implements $AddFoodStateCopyWith<$Res> {
  _$AddFoodStateCopyWithImpl(this._self, this._then);

  final AddFoodState _self;
  final $Res Function(AddFoodState) _then;

/// Create a copy of AddFoodState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meal = null,Object? query = null,Object? tab = null,Object? foods = null,Object? selectedId = freezed,Object? servingLabel = null,Object? error = freezed,Object? scannedFoodId = freezed,}) {
  return _then(AddFoodState(
meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as MealType,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as FoodTab,foods: null == foods ? _self.foods : foods // ignore: cast_nullable_to_non_nullable
as List<FoodItem>,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,servingLabel: null == servingLabel ? _self.servingLabel : servingLabel // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,scannedFoodId: freezed == scannedFoodId ? _self.scannedFoodId : scannedFoodId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddFoodState].
extension AddFoodStatePatterns on AddFoodState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddFoodState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddFoodState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddFoodState value)  $default,){
final _that = this;
switch (_that) {
case _AddFoodState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddFoodState value)?  $default,){
final _that = this;
switch (_that) {
case _AddFoodState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MealType meal,  String query,  FoodTab tab,  List<FoodItem> foods,  String? selectedId,  String servingLabel,  String? error,  String? scannedFoodId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddFoodState() when $default != null:
return $default(_that.meal,_that.query,_that.tab,_that.foods,_that.selectedId,_that.servingLabel,_that.error,_that.scannedFoodId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MealType meal,  String query,  FoodTab tab,  List<FoodItem> foods,  String? selectedId,  String servingLabel,  String? error,  String? scannedFoodId)  $default,) {final _that = this;
switch (_that) {
case _AddFoodState():
return $default(_that.meal,_that.query,_that.tab,_that.foods,_that.selectedId,_that.servingLabel,_that.error,_that.scannedFoodId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MealType meal,  String query,  FoodTab tab,  List<FoodItem> foods,  String? selectedId,  String servingLabel,  String? error,  String? scannedFoodId)?  $default,) {final _that = this;
switch (_that) {
case _AddFoodState() when $default != null:
return $default(_that.meal,_that.query,_that.tab,_that.foods,_that.selectedId,_that.servingLabel,_that.error,_that.scannedFoodId);case _:
  return null;

}
}

}

/// @nodoc


class _AddFoodState implements AddFoodState {
  const _AddFoodState({required this.meal, required this.query, required this.tab, required  List<FoodItem> foods, required this.selectedId, required this.servingLabel, this.error, this.scannedFoodId}): _foods = foods;
  

@override final  MealType meal;
@override final  String query;
@override final  FoodTab tab;
 final  List<FoodItem> _foods;
@override List<FoodItem> get foods {
  if (_foods is EqualUnmodifiableListView) return _foods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_foods);
}

@override final  String? selectedId;
@override final  String servingLabel;
/// Last search failure, shown as a toast by the sheet.
@override final  String? error;
/// The food found by the barcode scanner, so its log gets `barcode`.
@override final  String? scannedFoodId;

/// Create a copy of AddFoodState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddFoodStateCopyWith<_AddFoodState> get copyWith => __$AddFoodStateCopyWithImpl<_AddFoodState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddFoodState&&(identical(other.meal, meal) || other.meal == meal)&&(identical(other.query, query) || other.query == query)&&(identical(other.tab, tab) || other.tab == tab)&&const DeepCollectionEquality().equals(other.foods, _foods)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId)&&(identical(other.servingLabel, servingLabel) || other.servingLabel == servingLabel)&&(identical(other.error, error) || other.error == error)&&(identical(other.scannedFoodId, scannedFoodId) || other.scannedFoodId == scannedFoodId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,meal,query,tab,const DeepCollectionEquality().hash(_foods),selectedId,servingLabel,error,scannedFoodId);
}

@override
String toString() {
    return 'AddFoodState(meal: $meal, query: $query, tab: $tab, foods: $foods, selectedId: $selectedId, servingLabel: $servingLabel, error: $error, scannedFoodId: $scannedFoodId)';
}


}

/// @nodoc
abstract mixin class _$AddFoodStateCopyWith<$Res> implements $AddFoodStateCopyWith<$Res> {
  factory _$AddFoodStateCopyWith(_AddFoodState value, $Res Function(_AddFoodState) _then) = __$AddFoodStateCopyWithImpl;
@override @useResult
$Res call({
 MealType meal, String query, FoodTab tab, List<FoodItem> foods, String? selectedId, String servingLabel, String? error, String? scannedFoodId
});




}
/// @nodoc
class __$AddFoodStateCopyWithImpl<$Res>
    implements _$AddFoodStateCopyWith<$Res> {
  __$AddFoodStateCopyWithImpl(this._self, this._then);

  final _AddFoodState _self;
  final $Res Function(_AddFoodState) _then;

/// Create a copy of AddFoodState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meal = null,Object? query = null,Object? tab = null,Object? foods = null,Object? selectedId = freezed,Object? servingLabel = null,Object? error = freezed,Object? scannedFoodId = freezed,}) {
  return _then(_AddFoodState(
meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as MealType,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as FoodTab,foods: null == foods ? _self._foods : foods // ignore: cast_nullable_to_non_nullable
as List<FoodItem>,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,servingLabel: null == servingLabel ? _self.servingLabel : servingLabel // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,scannedFoodId: freezed == scannedFoodId ? _self.scannedFoodId : scannedFoodId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
