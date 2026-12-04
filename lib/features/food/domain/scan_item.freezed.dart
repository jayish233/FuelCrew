// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScanItem {

 String get id; String get name; double get grams; double get kcalPer100g; double get proteinPer100g; double get carbsPer100g; double get fatPer100g; ScanConfidence get confidence;/// Set when scan-food matched the name to a `foods` row.
 String? get foodId;
/// Create a copy of ScanItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanItemCopyWith<ScanItem> get copyWith => _$ScanItemCopyWithImpl<ScanItem>(this as ScanItem, _$identity);

  /// Serializes this ScanItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScanItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.grams, _this.grams) || other.grams == _this.grams)&&(identical(other.kcalPer100g, _this.kcalPer100g) || other.kcalPer100g == _this.kcalPer100g)&&(identical(other.proteinPer100g, _this.proteinPer100g) || other.proteinPer100g == _this.proteinPer100g)&&(identical(other.carbsPer100g, _this.carbsPer100g) || other.carbsPer100g == _this.carbsPer100g)&&(identical(other.fatPer100g, _this.fatPer100g) || other.fatPer100g == _this.fatPer100g)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence)&&(identical(other.foodId, _this.foodId) || other.foodId == _this.foodId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScanItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.grams,_this.kcalPer100g,_this.proteinPer100g,_this.carbsPer100g,_this.fatPer100g,_this.confidence,_this.foodId);
}

@override
String toString() {
  final _this = this as ScanItem;
  return 'ScanItem(id: ${_this.id}, name: ${_this.name}, grams: ${_this.grams}, kcalPer100g: ${_this.kcalPer100g}, proteinPer100g: ${_this.proteinPer100g}, carbsPer100g: ${_this.carbsPer100g}, fatPer100g: ${_this.fatPer100g}, confidence: ${_this.confidence}, foodId: ${_this.foodId})';
}


}

/// @nodoc
abstract mixin class $ScanItemCopyWith<$Res>  {
  factory $ScanItemCopyWith(ScanItem value, $Res Function(ScanItem) _then) = _$ScanItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, double grams, double kcalPer100g, double proteinPer100g, double carbsPer100g, double fatPer100g, ScanConfidence confidence, String? foodId
});




}
/// @nodoc
class _$ScanItemCopyWithImpl<$Res>
    implements $ScanItemCopyWith<$Res> {
  _$ScanItemCopyWithImpl(this._self, this._then);

  final ScanItem _self;
  final $Res Function(ScanItem) _then;

/// Create a copy of ScanItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? grams = null,Object? kcalPer100g = null,Object? proteinPer100g = null,Object? carbsPer100g = null,Object? fatPer100g = null,Object? confidence = null,Object? foodId = freezed,}) {
  return _then(ScanItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,kcalPer100g: null == kcalPer100g ? _self.kcalPer100g : kcalPer100g // ignore: cast_nullable_to_non_nullable
as double,proteinPer100g: null == proteinPer100g ? _self.proteinPer100g : proteinPer100g // ignore: cast_nullable_to_non_nullable
as double,carbsPer100g: null == carbsPer100g ? _self.carbsPer100g : carbsPer100g // ignore: cast_nullable_to_non_nullable
as double,fatPer100g: null == fatPer100g ? _self.fatPer100g : fatPer100g // ignore: cast_nullable_to_non_nullable
as double,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as ScanConfidence,foodId: freezed == foodId ? _self.foodId : foodId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanItem].
extension ScanItemPatterns on ScanItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanItem value)  $default,){
final _that = this;
switch (_that) {
case _ScanItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanItem value)?  $default,){
final _that = this;
switch (_that) {
case _ScanItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double grams,  double kcalPer100g,  double proteinPer100g,  double carbsPer100g,  double fatPer100g,  ScanConfidence confidence,  String? foodId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanItem() when $default != null:
return $default(_that.id,_that.name,_that.grams,_that.kcalPer100g,_that.proteinPer100g,_that.carbsPer100g,_that.fatPer100g,_that.confidence,_that.foodId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double grams,  double kcalPer100g,  double proteinPer100g,  double carbsPer100g,  double fatPer100g,  ScanConfidence confidence,  String? foodId)  $default,) {final _that = this;
switch (_that) {
case _ScanItem():
return $default(_that.id,_that.name,_that.grams,_that.kcalPer100g,_that.proteinPer100g,_that.carbsPer100g,_that.fatPer100g,_that.confidence,_that.foodId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double grams,  double kcalPer100g,  double proteinPer100g,  double carbsPer100g,  double fatPer100g,  ScanConfidence confidence,  String? foodId)?  $default,) {final _that = this;
switch (_that) {
case _ScanItem() when $default != null:
return $default(_that.id,_that.name,_that.grams,_that.kcalPer100g,_that.proteinPer100g,_that.carbsPer100g,_that.fatPer100g,_that.confidence,_that.foodId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScanItem implements ScanItem {
  const _ScanItem({required this.id, required this.name, required this.grams, required this.kcalPer100g, required this.proteinPer100g, required this.carbsPer100g, required this.fatPer100g, required this.confidence, this.foodId});
  factory _ScanItem.fromJson(Map<String, dynamic> json) => _$ScanItemFromJson(json);

@override final  String id;
@override final  String name;
@override final  double grams;
@override final  double kcalPer100g;
@override final  double proteinPer100g;
@override final  double carbsPer100g;
@override final  double fatPer100g;
@override final  ScanConfidence confidence;
/// Set when scan-food matched the name to a `foods` row.
@override final  String? foodId;

/// Create a copy of ScanItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanItemCopyWith<_ScanItem> get copyWith => __$ScanItemCopyWithImpl<_ScanItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScanItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.grams, grams) || other.grams == grams)&&(identical(other.kcalPer100g, kcalPer100g) || other.kcalPer100g == kcalPer100g)&&(identical(other.proteinPer100g, proteinPer100g) || other.proteinPer100g == proteinPer100g)&&(identical(other.carbsPer100g, carbsPer100g) || other.carbsPer100g == carbsPer100g)&&(identical(other.fatPer100g, fatPer100g) || other.fatPer100g == fatPer100g)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.foodId, foodId) || other.foodId == foodId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,grams,kcalPer100g,proteinPer100g,carbsPer100g,fatPer100g,confidence,foodId);
}

@override
String toString() {
    return 'ScanItem(id: $id, name: $name, grams: $grams, kcalPer100g: $kcalPer100g, proteinPer100g: $proteinPer100g, carbsPer100g: $carbsPer100g, fatPer100g: $fatPer100g, confidence: $confidence, foodId: $foodId)';
}


}

/// @nodoc
abstract mixin class _$ScanItemCopyWith<$Res> implements $ScanItemCopyWith<$Res> {
  factory _$ScanItemCopyWith(_ScanItem value, $Res Function(_ScanItem) _then) = __$ScanItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double grams, double kcalPer100g, double proteinPer100g, double carbsPer100g, double fatPer100g, ScanConfidence confidence, String? foodId
});




}
/// @nodoc
class __$ScanItemCopyWithImpl<$Res>
    implements _$ScanItemCopyWith<$Res> {
  __$ScanItemCopyWithImpl(this._self, this._then);

  final _ScanItem _self;
  final $Res Function(_ScanItem) _then;

/// Create a copy of ScanItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? grams = null,Object? kcalPer100g = null,Object? proteinPer100g = null,Object? carbsPer100g = null,Object? fatPer100g = null,Object? confidence = null,Object? foodId = freezed,}) {
  return _then(_ScanItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,kcalPer100g: null == kcalPer100g ? _self.kcalPer100g : kcalPer100g // ignore: cast_nullable_to_non_nullable
as double,proteinPer100g: null == proteinPer100g ? _self.proteinPer100g : proteinPer100g // ignore: cast_nullable_to_non_nullable
as double,carbsPer100g: null == carbsPer100g ? _self.carbsPer100g : carbsPer100g // ignore: cast_nullable_to_non_nullable
as double,fatPer100g: null == fatPer100g ? _self.fatPer100g : fatPer100g // ignore: cast_nullable_to_non_nullable
as double,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as ScanConfidence,foodId: freezed == foodId ? _self.foodId : foodId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
