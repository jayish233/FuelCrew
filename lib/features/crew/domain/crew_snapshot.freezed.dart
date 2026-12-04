// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crew_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrewMember {

 String get id; String get name; String get initials; int get rank; int get score; String get detail; bool get needsNudge; bool get isYou;
/// Create a copy of CrewMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrewMemberCopyWith<CrewMember> get copyWith => _$CrewMemberCopyWithImpl<CrewMember>(this as CrewMember, _$identity);

  /// Serializes this CrewMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrewMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrewMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.initials, _this.initials) || other.initials == _this.initials)&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.needsNudge, _this.needsNudge) || other.needsNudge == _this.needsNudge)&&(identical(other.isYou, _this.isYou) || other.isYou == _this.isYou));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrewMember;
  return Object.hash(runtimeType,_this.id,_this.name,_this.initials,_this.rank,_this.score,_this.detail,_this.needsNudge,_this.isYou);
}

@override
String toString() {
  final _this = this as CrewMember;
  return 'CrewMember(id: ${_this.id}, name: ${_this.name}, initials: ${_this.initials}, rank: ${_this.rank}, score: ${_this.score}, detail: ${_this.detail}, needsNudge: ${_this.needsNudge}, isYou: ${_this.isYou})';
}


}

/// @nodoc
abstract mixin class $CrewMemberCopyWith<$Res>  {
  factory $CrewMemberCopyWith(CrewMember value, $Res Function(CrewMember) _then) = _$CrewMemberCopyWithImpl;
@useResult
$Res call({
 String id, String name, String initials, int rank, int score, String detail, bool needsNudge, bool isYou
});




}
/// @nodoc
class _$CrewMemberCopyWithImpl<$Res>
    implements $CrewMemberCopyWith<$Res> {
  _$CrewMemberCopyWithImpl(this._self, this._then);

  final CrewMember _self;
  final $Res Function(CrewMember) _then;

/// Create a copy of CrewMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? initials = null,Object? rank = null,Object? score = null,Object? detail = null,Object? needsNudge = null,Object? isYou = null,}) {
  return _then(CrewMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,needsNudge: null == needsNudge ? _self.needsNudge : needsNudge // ignore: cast_nullable_to_non_nullable
as bool,isYou: null == isYou ? _self.isYou : isYou // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CrewMember].
extension CrewMemberPatterns on CrewMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrewMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrewMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrewMember value)  $default,){
final _that = this;
switch (_that) {
case _CrewMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrewMember value)?  $default,){
final _that = this;
switch (_that) {
case _CrewMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String initials,  int rank,  int score,  String detail,  bool needsNudge,  bool isYou)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrewMember() when $default != null:
return $default(_that.id,_that.name,_that.initials,_that.rank,_that.score,_that.detail,_that.needsNudge,_that.isYou);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String initials,  int rank,  int score,  String detail,  bool needsNudge,  bool isYou)  $default,) {final _that = this;
switch (_that) {
case _CrewMember():
return $default(_that.id,_that.name,_that.initials,_that.rank,_that.score,_that.detail,_that.needsNudge,_that.isYou);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String initials,  int rank,  int score,  String detail,  bool needsNudge,  bool isYou)?  $default,) {final _that = this;
switch (_that) {
case _CrewMember() when $default != null:
return $default(_that.id,_that.name,_that.initials,_that.rank,_that.score,_that.detail,_that.needsNudge,_that.isYou);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrewMember implements CrewMember {
  const _CrewMember({required this.id, required this.name, required this.initials, required this.rank, required this.score, required this.detail, required this.needsNudge, required this.isYou});
  factory _CrewMember.fromJson(Map<String, dynamic> json) => _$CrewMemberFromJson(json);

@override final  String id;
@override final  String name;
@override final  String initials;
@override final  int rank;
@override final  int score;
@override final  String detail;
@override final  bool needsNudge;
@override final  bool isYou;

/// Create a copy of CrewMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrewMemberCopyWith<_CrewMember> get copyWith => __$CrewMemberCopyWithImpl<_CrewMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrewMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrewMember&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.score, score) || other.score == score)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.needsNudge, needsNudge) || other.needsNudge == needsNudge)&&(identical(other.isYou, isYou) || other.isYou == isYou));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,initials,rank,score,detail,needsNudge,isYou);
}

@override
String toString() {
    return 'CrewMember(id: $id, name: $name, initials: $initials, rank: $rank, score: $score, detail: $detail, needsNudge: $needsNudge, isYou: $isYou)';
}


}

/// @nodoc
abstract mixin class _$CrewMemberCopyWith<$Res> implements $CrewMemberCopyWith<$Res> {
  factory _$CrewMemberCopyWith(_CrewMember value, $Res Function(_CrewMember) _then) = __$CrewMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String initials, int rank, int score, String detail, bool needsNudge, bool isYou
});




}
/// @nodoc
class __$CrewMemberCopyWithImpl<$Res>
    implements _$CrewMemberCopyWith<$Res> {
  __$CrewMemberCopyWithImpl(this._self, this._then);

  final _CrewMember _self;
  final $Res Function(_CrewMember) _then;

/// Create a copy of CrewMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? initials = null,Object? rank = null,Object? score = null,Object? detail = null,Object? needsNudge = null,Object? isYou = null,}) {
  return _then(_CrewMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,needsNudge: null == needsNudge ? _self.needsNudge : needsNudge // ignore: cast_nullable_to_non_nullable
as bool,isYou: null == isYou ? _self.isYou : isYou // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CrewActivity {

 String get id; String get text; String get timeLabel; String get tone;
/// Create a copy of CrewActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrewActivityCopyWith<CrewActivity> get copyWith => _$CrewActivityCopyWithImpl<CrewActivity>(this as CrewActivity, _$identity);

  /// Serializes this CrewActivity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrewActivity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrewActivity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.timeLabel, _this.timeLabel) || other.timeLabel == _this.timeLabel)&&(identical(other.tone, _this.tone) || other.tone == _this.tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrewActivity;
  return Object.hash(runtimeType,_this.id,_this.text,_this.timeLabel,_this.tone);
}

@override
String toString() {
  final _this = this as CrewActivity;
  return 'CrewActivity(id: ${_this.id}, text: ${_this.text}, timeLabel: ${_this.timeLabel}, tone: ${_this.tone})';
}


}

/// @nodoc
abstract mixin class $CrewActivityCopyWith<$Res>  {
  factory $CrewActivityCopyWith(CrewActivity value, $Res Function(CrewActivity) _then) = _$CrewActivityCopyWithImpl;
@useResult
$Res call({
 String id, String text, String timeLabel, String tone
});




}
/// @nodoc
class _$CrewActivityCopyWithImpl<$Res>
    implements $CrewActivityCopyWith<$Res> {
  _$CrewActivityCopyWithImpl(this._self, this._then);

  final CrewActivity _self;
  final $Res Function(CrewActivity) _then;

/// Create a copy of CrewActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? timeLabel = null,Object? tone = null,}) {
  return _then(CrewActivity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CrewActivity].
extension CrewActivityPatterns on CrewActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrewActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrewActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrewActivity value)  $default,){
final _that = this;
switch (_that) {
case _CrewActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrewActivity value)?  $default,){
final _that = this;
switch (_that) {
case _CrewActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text,  String timeLabel,  String tone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrewActivity() when $default != null:
return $default(_that.id,_that.text,_that.timeLabel,_that.tone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text,  String timeLabel,  String tone)  $default,) {final _that = this;
switch (_that) {
case _CrewActivity():
return $default(_that.id,_that.text,_that.timeLabel,_that.tone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text,  String timeLabel,  String tone)?  $default,) {final _that = this;
switch (_that) {
case _CrewActivity() when $default != null:
return $default(_that.id,_that.text,_that.timeLabel,_that.tone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrewActivity implements CrewActivity {
  const _CrewActivity({required this.id, required this.text, required this.timeLabel, required this.tone});
  factory _CrewActivity.fromJson(Map<String, dynamic> json) => _$CrewActivityFromJson(json);

@override final  String id;
@override final  String text;
@override final  String timeLabel;
@override final  String tone;

/// Create a copy of CrewActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrewActivityCopyWith<_CrewActivity> get copyWith => __$CrewActivityCopyWithImpl<_CrewActivity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrewActivityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrewActivity&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.tone, tone) || other.tone == tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,timeLabel,tone);
}

@override
String toString() {
    return 'CrewActivity(id: $id, text: $text, timeLabel: $timeLabel, tone: $tone)';
}


}

/// @nodoc
abstract mixin class _$CrewActivityCopyWith<$Res> implements $CrewActivityCopyWith<$Res> {
  factory _$CrewActivityCopyWith(_CrewActivity value, $Res Function(_CrewActivity) _then) = __$CrewActivityCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, String timeLabel, String tone
});




}
/// @nodoc
class __$CrewActivityCopyWithImpl<$Res>
    implements _$CrewActivityCopyWith<$Res> {
  __$CrewActivityCopyWithImpl(this._self, this._then);

  final _CrewActivity _self;
  final $Res Function(_CrewActivity) _then;

/// Create a copy of CrewActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? timeLabel = null,Object? tone = null,}) {
  return _then(_CrewActivity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CrewSnapshot {

 String get name; String get inviteCode; List<CrewMember> get members; List<CrewActivity> get activity;
/// Create a copy of CrewSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrewSnapshotCopyWith<CrewSnapshot> get copyWith => _$CrewSnapshotCopyWithImpl<CrewSnapshot>(this as CrewSnapshot, _$identity);

  /// Serializes this CrewSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrewSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrewSnapshot&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.inviteCode, _this.inviteCode) || other.inviteCode == _this.inviteCode)&&const DeepCollectionEquality().equals(other.members, _this.members)&&const DeepCollectionEquality().equals(other.activity, _this.activity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrewSnapshot;
  return Object.hash(runtimeType,_this.name,_this.inviteCode,const DeepCollectionEquality().hash(_this.members),const DeepCollectionEquality().hash(_this.activity));
}

@override
String toString() {
  final _this = this as CrewSnapshot;
  return 'CrewSnapshot(name: ${_this.name}, inviteCode: ${_this.inviteCode}, members: ${_this.members}, activity: ${_this.activity})';
}


}

/// @nodoc
abstract mixin class $CrewSnapshotCopyWith<$Res>  {
  factory $CrewSnapshotCopyWith(CrewSnapshot value, $Res Function(CrewSnapshot) _then) = _$CrewSnapshotCopyWithImpl;
@useResult
$Res call({
 String name, String inviteCode, List<CrewMember> members, List<CrewActivity> activity
});




}
/// @nodoc
class _$CrewSnapshotCopyWithImpl<$Res>
    implements $CrewSnapshotCopyWith<$Res> {
  _$CrewSnapshotCopyWithImpl(this._self, this._then);

  final CrewSnapshot _self;
  final $Res Function(CrewSnapshot) _then;

/// Create a copy of CrewSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? inviteCode = null,Object? members = null,Object? activity = null,}) {
  return _then(CrewSnapshot(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<CrewMember>,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as List<CrewActivity>,
  ));
}

}


/// Adds pattern-matching-related methods to [CrewSnapshot].
extension CrewSnapshotPatterns on CrewSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrewSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrewSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrewSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _CrewSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrewSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _CrewSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String inviteCode,  List<CrewMember> members,  List<CrewActivity> activity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrewSnapshot() when $default != null:
return $default(_that.name,_that.inviteCode,_that.members,_that.activity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String inviteCode,  List<CrewMember> members,  List<CrewActivity> activity)  $default,) {final _that = this;
switch (_that) {
case _CrewSnapshot():
return $default(_that.name,_that.inviteCode,_that.members,_that.activity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String inviteCode,  List<CrewMember> members,  List<CrewActivity> activity)?  $default,) {final _that = this;
switch (_that) {
case _CrewSnapshot() when $default != null:
return $default(_that.name,_that.inviteCode,_that.members,_that.activity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrewSnapshot implements CrewSnapshot {
  const _CrewSnapshot({required this.name, required this.inviteCode, required  List<CrewMember> members, required  List<CrewActivity> activity}): _members = members,_activity = activity;
  factory _CrewSnapshot.fromJson(Map<String, dynamic> json) => _$CrewSnapshotFromJson(json);

@override final  String name;
@override final  String inviteCode;
 final  List<CrewMember> _members;
@override List<CrewMember> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

 final  List<CrewActivity> _activity;
@override List<CrewActivity> get activity {
  if (_activity is EqualUnmodifiableListView) return _activity;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activity);
}


/// Create a copy of CrewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrewSnapshotCopyWith<_CrewSnapshot> get copyWith => __$CrewSnapshotCopyWithImpl<_CrewSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrewSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrewSnapshot&&(identical(other.name, name) || other.name == name)&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&const DeepCollectionEquality().equals(other.members, _members)&&const DeepCollectionEquality().equals(other.activity, _activity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,inviteCode,const DeepCollectionEquality().hash(_members),const DeepCollectionEquality().hash(_activity));
}

@override
String toString() {
    return 'CrewSnapshot(name: $name, inviteCode: $inviteCode, members: $members, activity: $activity)';
}


}

/// @nodoc
abstract mixin class _$CrewSnapshotCopyWith<$Res> implements $CrewSnapshotCopyWith<$Res> {
  factory _$CrewSnapshotCopyWith(_CrewSnapshot value, $Res Function(_CrewSnapshot) _then) = __$CrewSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String name, String inviteCode, List<CrewMember> members, List<CrewActivity> activity
});




}
/// @nodoc
class __$CrewSnapshotCopyWithImpl<$Res>
    implements _$CrewSnapshotCopyWith<$Res> {
  __$CrewSnapshotCopyWithImpl(this._self, this._then);

  final _CrewSnapshot _self;
  final $Res Function(_CrewSnapshot) _then;

/// Create a copy of CrewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? inviteCode = null,Object? members = null,Object? activity = null,}) {
  return _then(_CrewSnapshot(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<CrewMember>,activity: null == activity ? _self._activity : activity // ignore: cast_nullable_to_non_nullable
as List<CrewActivity>,
  ));
}


}

// dart format on
