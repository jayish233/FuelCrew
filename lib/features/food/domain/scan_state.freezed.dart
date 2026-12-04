// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanState {

 Uint8List? get photo; String get mime; bool get scanning; List<ScanItem>? get items; bool get attachPhoto; bool get saving;
/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStateCopyWith<ScanState> get copyWith => _$ScanStateCopyWithImpl<ScanState>(this as ScanState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanState&&const DeepCollectionEquality().equals(other.photo, _this.photo)&&(identical(other.mime, _this.mime) || other.mime == _this.mime)&&(identical(other.scanning, _this.scanning) || other.scanning == _this.scanning)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.attachPhoto, _this.attachPhoto) || other.attachPhoto == _this.attachPhoto)&&(identical(other.saving, _this.saving) || other.saving == _this.saving));
}


@override
int get hashCode {
  final _this = this as ScanState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.photo),_this.mime,_this.scanning,const DeepCollectionEquality().hash(_this.items),_this.attachPhoto,_this.saving);
}

@override
String toString() {
  final _this = this as ScanState;
  return 'ScanState(photo: ${_this.photo}, mime: ${_this.mime}, scanning: ${_this.scanning}, items: ${_this.items}, attachPhoto: ${_this.attachPhoto}, saving: ${_this.saving})';
}


}

/// @nodoc
abstract mixin class $ScanStateCopyWith<$Res>  {
  factory $ScanStateCopyWith(ScanState value, $Res Function(ScanState) _then) = _$ScanStateCopyWithImpl;
@useResult
$Res call({
 Uint8List? photo, String mime, bool scanning, List<ScanItem>? items, bool attachPhoto, bool saving
});




}
/// @nodoc
class _$ScanStateCopyWithImpl<$Res>
    implements $ScanStateCopyWith<$Res> {
  _$ScanStateCopyWithImpl(this._self, this._then);

  final ScanState _self;
  final $Res Function(ScanState) _then;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? photo = freezed,Object? mime = null,Object? scanning = null,Object? items = freezed,Object? attachPhoto = null,Object? saving = null,}) {
  return _then(ScanState(
photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Uint8List?,mime: null == mime ? _self.mime : mime // ignore: cast_nullable_to_non_nullable
as String,scanning: null == scanning ? _self.scanning : scanning // ignore: cast_nullable_to_non_nullable
as bool,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ScanItem>?,attachPhoto: null == attachPhoto ? _self.attachPhoto : attachPhoto // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanState].
extension ScanStatePatterns on ScanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanState value)  $default,){
final _that = this;
switch (_that) {
case _ScanState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanState value)?  $default,){
final _that = this;
switch (_that) {
case _ScanState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List? photo,  String mime,  bool scanning,  List<ScanItem>? items,  bool attachPhoto,  bool saving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanState() when $default != null:
return $default(_that.photo,_that.mime,_that.scanning,_that.items,_that.attachPhoto,_that.saving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List? photo,  String mime,  bool scanning,  List<ScanItem>? items,  bool attachPhoto,  bool saving)  $default,) {final _that = this;
switch (_that) {
case _ScanState():
return $default(_that.photo,_that.mime,_that.scanning,_that.items,_that.attachPhoto,_that.saving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List? photo,  String mime,  bool scanning,  List<ScanItem>? items,  bool attachPhoto,  bool saving)?  $default,) {final _that = this;
switch (_that) {
case _ScanState() when $default != null:
return $default(_that.photo,_that.mime,_that.scanning,_that.items,_that.attachPhoto,_that.saving);case _:
  return null;

}
}

}

/// @nodoc


class _ScanState implements ScanState {
  const _ScanState({this.photo, this.mime = 'image/jpeg', this.scanning = false,  List<ScanItem>? items, this.attachPhoto = false, this.saving = false}): _items = items;
  

@override final  Uint8List? photo;
@override@JsonKey() final  String mime;
@override@JsonKey() final  bool scanning;
 final  List<ScanItem>? _items;
@override List<ScanItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool attachPhoto;
@override@JsonKey() final  bool saving;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanStateCopyWith<_ScanState> get copyWith => __$ScanStateCopyWithImpl<_ScanState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanState&&const DeepCollectionEquality().equals(other.photo, photo)&&(identical(other.mime, mime) || other.mime == mime)&&(identical(other.scanning, scanning) || other.scanning == scanning)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.attachPhoto, attachPhoto) || other.attachPhoto == attachPhoto)&&(identical(other.saving, saving) || other.saving == saving));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(photo),mime,scanning,const DeepCollectionEquality().hash(_items),attachPhoto,saving);
}

@override
String toString() {
    return 'ScanState(photo: $photo, mime: $mime, scanning: $scanning, items: $items, attachPhoto: $attachPhoto, saving: $saving)';
}


}

/// @nodoc
abstract mixin class _$ScanStateCopyWith<$Res> implements $ScanStateCopyWith<$Res> {
  factory _$ScanStateCopyWith(_ScanState value, $Res Function(_ScanState) _then) = __$ScanStateCopyWithImpl;
@override @useResult
$Res call({
 Uint8List? photo, String mime, bool scanning, List<ScanItem>? items, bool attachPhoto, bool saving
});




}
/// @nodoc
class __$ScanStateCopyWithImpl<$Res>
    implements _$ScanStateCopyWith<$Res> {
  __$ScanStateCopyWithImpl(this._self, this._then);

  final _ScanState _self;
  final $Res Function(_ScanState) _then;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? photo = freezed,Object? mime = null,Object? scanning = null,Object? items = freezed,Object? attachPhoto = null,Object? saving = null,}) {
  return _then(_ScanState(
photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Uint8List?,mime: null == mime ? _self.mime : mime // ignore: cast_nullable_to_non_nullable
as String,scanning: null == scanning ? _self.scanning : scanning // ignore: cast_nullable_to_non_nullable
as bool,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ScanItem>?,attachPhoto: null == attachPhoto ? _self.attachPhoto : attachPhoto // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
