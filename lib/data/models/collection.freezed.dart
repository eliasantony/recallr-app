// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollectionModel {

 String get id; String get name; String? get description; String? get color;// "#RRGGBB" (optional)
 String? get icon;// string key (optional)
@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of CollectionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionModelCopyWith<CollectionModel> get copyWith => _$CollectionModelCopyWithImpl<CollectionModel>(this as CollectionModel, _$identity);

  /// Serializes this CollectionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,color,icon,createdAt,updatedAt);

@override
String toString() {
  return 'CollectionModel(id: $id, name: $name, description: $description, color: $color, icon: $icon, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $CollectionModelCopyWith<$Res>  {
  factory $CollectionModelCopyWith(CollectionModel value, $Res Function(CollectionModel) _then) = _$CollectionModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? color, String? icon,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$CollectionModelCopyWithImpl<$Res>
    implements $CollectionModelCopyWith<$Res> {
  _$CollectionModelCopyWithImpl(this._self, this._then);

  final CollectionModel _self;
  final $Res Function(CollectionModel) _then;

/// Create a copy of CollectionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? color = freezed,Object? icon = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionModel].
extension CollectionModelPatterns on CollectionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollectionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollectionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollectionModel value)  $default,){
final _that = this;
switch (_that) {
case _CollectionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollectionModel value)?  $default,){
final _that = this;
switch (_that) {
case _CollectionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? color,  String? icon, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollectionModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.color,_that.icon,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? color,  String? icon, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CollectionModel():
return $default(_that.id,_that.name,_that.description,_that.color,_that.icon,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? color,  String? icon, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CollectionModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.color,_that.icon,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollectionModel implements CollectionModel {
  const _CollectionModel({required this.id, required this.name, this.description, this.color, this.icon, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _CollectionModel.fromJson(Map<String, dynamic> json) => _$CollectionModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String? color;
// "#RRGGBB" (optional)
@override final  String? icon;
// string key (optional)
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of CollectionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionModelCopyWith<_CollectionModel> get copyWith => __$CollectionModelCopyWithImpl<_CollectionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollectionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollectionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,color,icon,createdAt,updatedAt);

@override
String toString() {
  return 'CollectionModel(id: $id, name: $name, description: $description, color: $color, icon: $icon, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CollectionModelCopyWith<$Res> implements $CollectionModelCopyWith<$Res> {
  factory _$CollectionModelCopyWith(_CollectionModel value, $Res Function(_CollectionModel) _then) = __$CollectionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? color, String? icon,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$CollectionModelCopyWithImpl<$Res>
    implements _$CollectionModelCopyWith<$Res> {
  __$CollectionModelCopyWithImpl(this._self, this._then);

  final _CollectionModel _self;
  final $Res Function(_CollectionModel) _then;

/// Create a copy of CollectionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? color = freezed,Object? icon = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_CollectionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CollectionList {

 List<CollectionModel> get items; int get page;@JsonKey(name: 'page_size') int get page_size;
/// Create a copy of CollectionList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionListCopyWith<CollectionList> get copyWith => _$CollectionListCopyWithImpl<CollectionList>(this as CollectionList, _$identity);

  /// Serializes this CollectionList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionList&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.page_size, page_size) || other.page_size == page_size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,page_size);

@override
String toString() {
  return 'CollectionList(items: $items, page: $page, page_size: $page_size)';
}


}

/// @nodoc
abstract mixin class $CollectionListCopyWith<$Res>  {
  factory $CollectionListCopyWith(CollectionList value, $Res Function(CollectionList) _then) = _$CollectionListCopyWithImpl;
@useResult
$Res call({
 List<CollectionModel> items, int page,@JsonKey(name: 'page_size') int page_size
});




}
/// @nodoc
class _$CollectionListCopyWithImpl<$Res>
    implements $CollectionListCopyWith<$Res> {
  _$CollectionListCopyWithImpl(this._self, this._then);

  final CollectionList _self;
  final $Res Function(CollectionList) _then;

/// Create a copy of CollectionList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? page_size = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CollectionModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,page_size: null == page_size ? _self.page_size : page_size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionList].
extension CollectionListPatterns on CollectionList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollectionList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollectionList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollectionList value)  $default,){
final _that = this;
switch (_that) {
case _CollectionList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollectionList value)?  $default,){
final _that = this;
switch (_that) {
case _CollectionList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CollectionModel> items,  int page, @JsonKey(name: 'page_size')  int page_size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollectionList() when $default != null:
return $default(_that.items,_that.page,_that.page_size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CollectionModel> items,  int page, @JsonKey(name: 'page_size')  int page_size)  $default,) {final _that = this;
switch (_that) {
case _CollectionList():
return $default(_that.items,_that.page,_that.page_size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CollectionModel> items,  int page, @JsonKey(name: 'page_size')  int page_size)?  $default,) {final _that = this;
switch (_that) {
case _CollectionList() when $default != null:
return $default(_that.items,_that.page,_that.page_size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollectionList implements CollectionList {
  const _CollectionList({required final  List<CollectionModel> items, required this.page, @JsonKey(name: 'page_size') required this.page_size}): _items = items;
  factory _CollectionList.fromJson(Map<String, dynamic> json) => _$CollectionListFromJson(json);

 final  List<CollectionModel> _items;
@override List<CollectionModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override@JsonKey(name: 'page_size') final  int page_size;

/// Create a copy of CollectionList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionListCopyWith<_CollectionList> get copyWith => __$CollectionListCopyWithImpl<_CollectionList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollectionListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollectionList&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.page_size, page_size) || other.page_size == page_size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,page_size);

@override
String toString() {
  return 'CollectionList(items: $items, page: $page, page_size: $page_size)';
}


}

/// @nodoc
abstract mixin class _$CollectionListCopyWith<$Res> implements $CollectionListCopyWith<$Res> {
  factory _$CollectionListCopyWith(_CollectionList value, $Res Function(_CollectionList) _then) = __$CollectionListCopyWithImpl;
@override @useResult
$Res call({
 List<CollectionModel> items, int page,@JsonKey(name: 'page_size') int page_size
});




}
/// @nodoc
class __$CollectionListCopyWithImpl<$Res>
    implements _$CollectionListCopyWith<$Res> {
  __$CollectionListCopyWithImpl(this._self, this._then);

  final _CollectionList _self;
  final $Res Function(_CollectionList) _then;

/// Create a copy of CollectionList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? page_size = null,}) {
  return _then(_CollectionList(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CollectionModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,page_size: null == page_size ? _self.page_size : page_size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CollectionItems {

 List<ItemSummary> get items; int get page;@JsonKey(name: 'page_size') int get page_size;
/// Create a copy of CollectionItems
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionItemsCopyWith<CollectionItems> get copyWith => _$CollectionItemsCopyWithImpl<CollectionItems>(this as CollectionItems, _$identity);

  /// Serializes this CollectionItems to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionItems&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.page_size, page_size) || other.page_size == page_size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,page_size);

@override
String toString() {
  return 'CollectionItems(items: $items, page: $page, page_size: $page_size)';
}


}

/// @nodoc
abstract mixin class $CollectionItemsCopyWith<$Res>  {
  factory $CollectionItemsCopyWith(CollectionItems value, $Res Function(CollectionItems) _then) = _$CollectionItemsCopyWithImpl;
@useResult
$Res call({
 List<ItemSummary> items, int page,@JsonKey(name: 'page_size') int page_size
});




}
/// @nodoc
class _$CollectionItemsCopyWithImpl<$Res>
    implements $CollectionItemsCopyWith<$Res> {
  _$CollectionItemsCopyWithImpl(this._self, this._then);

  final CollectionItems _self;
  final $Res Function(CollectionItems) _then;

/// Create a copy of CollectionItems
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? page_size = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,page_size: null == page_size ? _self.page_size : page_size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionItems].
extension CollectionItemsPatterns on CollectionItems {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollectionItems value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollectionItems() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollectionItems value)  $default,){
final _that = this;
switch (_that) {
case _CollectionItems():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollectionItems value)?  $default,){
final _that = this;
switch (_that) {
case _CollectionItems() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ItemSummary> items,  int page, @JsonKey(name: 'page_size')  int page_size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollectionItems() when $default != null:
return $default(_that.items,_that.page,_that.page_size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ItemSummary> items,  int page, @JsonKey(name: 'page_size')  int page_size)  $default,) {final _that = this;
switch (_that) {
case _CollectionItems():
return $default(_that.items,_that.page,_that.page_size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ItemSummary> items,  int page, @JsonKey(name: 'page_size')  int page_size)?  $default,) {final _that = this;
switch (_that) {
case _CollectionItems() when $default != null:
return $default(_that.items,_that.page,_that.page_size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollectionItems implements CollectionItems {
  const _CollectionItems({required final  List<ItemSummary> items, required this.page, @JsonKey(name: 'page_size') required this.page_size}): _items = items;
  factory _CollectionItems.fromJson(Map<String, dynamic> json) => _$CollectionItemsFromJson(json);

 final  List<ItemSummary> _items;
@override List<ItemSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override@JsonKey(name: 'page_size') final  int page_size;

/// Create a copy of CollectionItems
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionItemsCopyWith<_CollectionItems> get copyWith => __$CollectionItemsCopyWithImpl<_CollectionItems>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollectionItemsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollectionItems&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.page_size, page_size) || other.page_size == page_size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,page_size);

@override
String toString() {
  return 'CollectionItems(items: $items, page: $page, page_size: $page_size)';
}


}

/// @nodoc
abstract mixin class _$CollectionItemsCopyWith<$Res> implements $CollectionItemsCopyWith<$Res> {
  factory _$CollectionItemsCopyWith(_CollectionItems value, $Res Function(_CollectionItems) _then) = __$CollectionItemsCopyWithImpl;
@override @useResult
$Res call({
 List<ItemSummary> items, int page,@JsonKey(name: 'page_size') int page_size
});




}
/// @nodoc
class __$CollectionItemsCopyWithImpl<$Res>
    implements _$CollectionItemsCopyWith<$Res> {
  __$CollectionItemsCopyWithImpl(this._self, this._then);

  final _CollectionItems _self;
  final $Res Function(_CollectionItems) _then;

/// Create a copy of CollectionItems
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? page_size = null,}) {
  return _then(_CollectionItems(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,page_size: null == page_size ? _self.page_size : page_size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
