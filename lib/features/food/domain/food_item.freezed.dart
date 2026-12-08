// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServingOption {

 String get label; double get grams;
/// Create a copy of ServingOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServingOptionCopyWith<ServingOption> get copyWith => _$ServingOptionCopyWithImpl<ServingOption>(this as ServingOption, _$identity);

  /// Serializes this ServingOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServingOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServingOption&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.grams, _this.grams) || other.grams == _this.grams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServingOption;
  return Object.hash(runtimeType,_this.label,_this.grams);
}

@override
String toString() {
  final _this = this as ServingOption;
  return 'ServingOption(label: ${_this.label}, grams: ${_this.grams})';
}


}

/// @nodoc
abstract mixin class $ServingOptionCopyWith<$Res>  {
  factory $ServingOptionCopyWith(ServingOption value, $Res Function(ServingOption) _then) = _$ServingOptionCopyWithImpl;
@useResult
$Res call({
 String label, double grams
});




}
/// @nodoc
class _$ServingOptionCopyWithImpl<$Res>
    implements $ServingOptionCopyWith<$Res> {
  _$ServingOptionCopyWithImpl(this._self, this._then);

  final ServingOption _self;
  final $Res Function(ServingOption) _then;

/// Create a copy of ServingOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? grams = null,}) {
  return _then(ServingOption(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ServingOption].
extension ServingOptionPatterns on ServingOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServingOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServingOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServingOption value)  $default,){
final _that = this;
switch (_that) {
case _ServingOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServingOption value)?  $default,){
final _that = this;
switch (_that) {
case _ServingOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  double grams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServingOption() when $default != null:
return $default(_that.label,_that.grams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  double grams)  $default,) {final _that = this;
switch (_that) {
case _ServingOption():
return $default(_that.label,_that.grams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  double grams)?  $default,) {final _that = this;
switch (_that) {
case _ServingOption() when $default != null:
return $default(_that.label,_that.grams);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServingOption implements ServingOption {
  const _ServingOption({required this.label, required this.grams});
  factory _ServingOption.fromJson(Map<String, dynamic> json) => _$ServingOptionFromJson(json);

@override final  String label;
@override final  double grams;

/// Create a copy of ServingOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServingOptionCopyWith<_ServingOption> get copyWith => __$ServingOptionCopyWithImpl<_ServingOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServingOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServingOption&&(identical(other.label, label) || other.label == label)&&(identical(other.grams, grams) || other.grams == grams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,grams);
}

@override
String toString() {
    return 'ServingOption(label: $label, grams: $grams)';
}


}

/// @nodoc
abstract mixin class _$ServingOptionCopyWith<$Res> implements $ServingOptionCopyWith<$Res> {
  factory _$ServingOptionCopyWith(_ServingOption value, $Res Function(_ServingOption) _then) = __$ServingOptionCopyWithImpl;
@override @useResult
$Res call({
 String label, double grams
});




}
/// @nodoc
class __$ServingOptionCopyWithImpl<$Res>
    implements _$ServingOptionCopyWith<$Res> {
  __$ServingOptionCopyWithImpl(this._self, this._then);

  final _ServingOption _self;
  final $Res Function(_ServingOption) _then;

/// Create a copy of ServingOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? grams = null,}) {
  return _then(_ServingOption(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$FoodItem {

 String get id; String get name; double get kcalPer100g; double get proteinPer100g; double get carbsPer100g; double get fatPer100g; String? get brand; String? get subtitle; List<ServingOption> get servings; bool get recent; bool get favorite; String get source; String? get barcode;/// A custom food the signed-in user made, so they may edit or delete it.
 bool get mine;
/// Create a copy of FoodItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemCopyWith<FoodItem> get copyWith => _$FoodItemCopyWithImpl<FoodItem>(this as FoodItem, _$identity);

  /// Serializes this FoodItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kcalPer100g, _this.kcalPer100g) || other.kcalPer100g == _this.kcalPer100g)&&(identical(other.proteinPer100g, _this.proteinPer100g) || other.proteinPer100g == _this.proteinPer100g)&&(identical(other.carbsPer100g, _this.carbsPer100g) || other.carbsPer100g == _this.carbsPer100g)&&(identical(other.fatPer100g, _this.fatPer100g) || other.fatPer100g == _this.fatPer100g)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&const DeepCollectionEquality().equals(other.servings, _this.servings)&&(identical(other.recent, _this.recent) || other.recent == _this.recent)&&(identical(other.favorite, _this.favorite) || other.favorite == _this.favorite)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.mine, _this.mine) || other.mine == _this.mine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.kcalPer100g,_this.proteinPer100g,_this.carbsPer100g,_this.fatPer100g,_this.brand,_this.subtitle,const DeepCollectionEquality().hash(_this.servings),_this.recent,_this.favorite,_this.source,_this.barcode,_this.mine);
}

@override
String toString() {
  final _this = this as FoodItem;
  return 'FoodItem(id: ${_this.id}, name: ${_this.name}, kcalPer100g: ${_this.kcalPer100g}, proteinPer100g: ${_this.proteinPer100g}, carbsPer100g: ${_this.carbsPer100g}, fatPer100g: ${_this.fatPer100g}, brand: ${_this.brand}, subtitle: ${_this.subtitle}, servings: ${_this.servings}, recent: ${_this.recent}, favorite: ${_this.favorite}, source: ${_this.source}, barcode: ${_this.barcode}, mine: ${_this.mine})';
}


}

/// @nodoc
abstract mixin class $FoodItemCopyWith<$Res>  {
  factory $FoodItemCopyWith(FoodItem value, $Res Function(FoodItem) _then) = _$FoodItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, double kcalPer100g, double proteinPer100g, double carbsPer100g, double fatPer100g, String? brand, String? subtitle, List<ServingOption> servings, bool recent, bool favorite, String source, String? barcode, bool mine
});




}
/// @nodoc
class _$FoodItemCopyWithImpl<$Res>
    implements $FoodItemCopyWith<$Res> {
  _$FoodItemCopyWithImpl(this._self, this._then);

  final FoodItem _self;
  final $Res Function(FoodItem) _then;

/// Create a copy of FoodItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kcalPer100g = null,Object? proteinPer100g = null,Object? carbsPer100g = null,Object? fatPer100g = null,Object? brand = freezed,Object? subtitle = freezed,Object? servings = null,Object? recent = null,Object? favorite = null,Object? source = null,Object? barcode = freezed,Object? mine = null,}) {
  return _then(FoodItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kcalPer100g: null == kcalPer100g ? _self.kcalPer100g : kcalPer100g // ignore: cast_nullable_to_non_nullable
as double,proteinPer100g: null == proteinPer100g ? _self.proteinPer100g : proteinPer100g // ignore: cast_nullable_to_non_nullable
as double,carbsPer100g: null == carbsPer100g ? _self.carbsPer100g : carbsPer100g // ignore: cast_nullable_to_non_nullable
as double,fatPer100g: null == fatPer100g ? _self.fatPer100g : fatPer100g // ignore: cast_nullable_to_non_nullable
as double,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as List<ServingOption>,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as bool,favorite: null == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as bool,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItem].
extension FoodItemPatterns on FoodItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItem value)  $default,){
final _that = this;
switch (_that) {
case _FoodItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItem value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double kcalPer100g,  double proteinPer100g,  double carbsPer100g,  double fatPer100g,  String? brand,  String? subtitle,  List<ServingOption> servings,  bool recent,  bool favorite,  String source,  String? barcode,  bool mine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItem() when $default != null:
return $default(_that.id,_that.name,_that.kcalPer100g,_that.proteinPer100g,_that.carbsPer100g,_that.fatPer100g,_that.brand,_that.subtitle,_that.servings,_that.recent,_that.favorite,_that.source,_that.barcode,_that.mine);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double kcalPer100g,  double proteinPer100g,  double carbsPer100g,  double fatPer100g,  String? brand,  String? subtitle,  List<ServingOption> servings,  bool recent,  bool favorite,  String source,  String? barcode,  bool mine)  $default,) {final _that = this;
switch (_that) {
case _FoodItem():
return $default(_that.id,_that.name,_that.kcalPer100g,_that.proteinPer100g,_that.carbsPer100g,_that.fatPer100g,_that.brand,_that.subtitle,_that.servings,_that.recent,_that.favorite,_that.source,_that.barcode,_that.mine);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double kcalPer100g,  double proteinPer100g,  double carbsPer100g,  double fatPer100g,  String? brand,  String? subtitle,  List<ServingOption> servings,  bool recent,  bool favorite,  String source,  String? barcode,  bool mine)?  $default,) {final _that = this;
switch (_that) {
case _FoodItem() when $default != null:
return $default(_that.id,_that.name,_that.kcalPer100g,_that.proteinPer100g,_that.carbsPer100g,_that.fatPer100g,_that.brand,_that.subtitle,_that.servings,_that.recent,_that.favorite,_that.source,_that.barcode,_that.mine);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItem implements FoodItem {
  const _FoodItem({required this.id, required this.name, required this.kcalPer100g, required this.proteinPer100g, required this.carbsPer100g, required this.fatPer100g, this.brand, this.subtitle,  List<ServingOption> servings = const <ServingOption>[], this.recent = false, this.favorite = false, this.source = 'seed', this.barcode, this.mine = false}): _servings = servings;
  factory _FoodItem.fromJson(Map<String, dynamic> json) => _$FoodItemFromJson(json);

@override final  String id;
@override final  String name;
@override final  double kcalPer100g;
@override final  double proteinPer100g;
@override final  double carbsPer100g;
@override final  double fatPer100g;
@override final  String? brand;
@override final  String? subtitle;
 final  List<ServingOption> _servings;
@override@JsonKey() List<ServingOption> get servings {
  if (_servings is EqualUnmodifiableListView) return _servings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_servings);
}

@override@JsonKey() final  bool recent;
@override@JsonKey() final  bool favorite;
@override@JsonKey() final  String source;
@override final  String? barcode;
/// A custom food the signed-in user made, so they may edit or delete it.
@override@JsonKey() final  bool mine;

/// Create a copy of FoodItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemCopyWith<_FoodItem> get copyWith => __$FoodItemCopyWithImpl<_FoodItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kcalPer100g, kcalPer100g) || other.kcalPer100g == kcalPer100g)&&(identical(other.proteinPer100g, proteinPer100g) || other.proteinPer100g == proteinPer100g)&&(identical(other.carbsPer100g, carbsPer100g) || other.carbsPer100g == carbsPer100g)&&(identical(other.fatPer100g, fatPer100g) || other.fatPer100g == fatPer100g)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.servings, _servings)&&(identical(other.recent, recent) || other.recent == recent)&&(identical(other.favorite, favorite) || other.favorite == favorite)&&(identical(other.source, source) || other.source == source)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.mine, mine) || other.mine == mine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,kcalPer100g,proteinPer100g,carbsPer100g,fatPer100g,brand,subtitle,const DeepCollectionEquality().hash(_servings),recent,favorite,source,barcode,mine);
}

@override
String toString() {
    return 'FoodItem(id: $id, name: $name, kcalPer100g: $kcalPer100g, proteinPer100g: $proteinPer100g, carbsPer100g: $carbsPer100g, fatPer100g: $fatPer100g, brand: $brand, subtitle: $subtitle, servings: $servings, recent: $recent, favorite: $favorite, source: $source, barcode: $barcode, mine: $mine)';
}


}

/// @nodoc
abstract mixin class _$FoodItemCopyWith<$Res> implements $FoodItemCopyWith<$Res> {
  factory _$FoodItemCopyWith(_FoodItem value, $Res Function(_FoodItem) _then) = __$FoodItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double kcalPer100g, double proteinPer100g, double carbsPer100g, double fatPer100g, String? brand, String? subtitle, List<ServingOption> servings, bool recent, bool favorite, String source, String? barcode, bool mine
});




}
/// @nodoc
class __$FoodItemCopyWithImpl<$Res>
    implements _$FoodItemCopyWith<$Res> {
  __$FoodItemCopyWithImpl(this._self, this._then);

  final _FoodItem _self;
  final $Res Function(_FoodItem) _then;

/// Create a copy of FoodItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kcalPer100g = null,Object? proteinPer100g = null,Object? carbsPer100g = null,Object? fatPer100g = null,Object? brand = freezed,Object? subtitle = freezed,Object? servings = null,Object? recent = null,Object? favorite = null,Object? source = null,Object? barcode = freezed,Object? mine = null,}) {
  return _then(_FoodItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kcalPer100g: null == kcalPer100g ? _self.kcalPer100g : kcalPer100g // ignore: cast_nullable_to_non_nullable
as double,proteinPer100g: null == proteinPer100g ? _self.proteinPer100g : proteinPer100g // ignore: cast_nullable_to_non_nullable
as double,carbsPer100g: null == carbsPer100g ? _self.carbsPer100g : carbsPer100g // ignore: cast_nullable_to_non_nullable
as double,fatPer100g: null == fatPer100g ? _self.fatPer100g : fatPer100g // ignore: cast_nullable_to_non_nullable
as double,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,servings: null == servings ? _self._servings : servings // ignore: cast_nullable_to_non_nullable
as List<ServingOption>,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as bool,favorite: null == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as bool,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
