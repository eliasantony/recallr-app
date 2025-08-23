// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemSummary {

 String get id; String get title; String get platform; String get url; List<String> get topics;@JsonKey(name: 'is_recipe') bool get isRecipe;@JsonKey(name: 'author_name') String? get authorName;@JsonKey(name: 'published_at') DateTime? get publishedAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'thumb_url') String? get thumbUrl; String? get summary;
/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<ItemSummary> get copyWith => _$ItemSummaryCopyWithImpl<ItemSummary>(this as ItemSummary, _$identity);

  /// Serializes this ItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.topics, topics)&&(identical(other.isRecipe, isRecipe) || other.isRecipe == isRecipe)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl)&&(identical(other.summary, summary) || other.summary == summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,platform,url,const DeepCollectionEquality().hash(topics),isRecipe,authorName,publishedAt,createdAt,thumbUrl,summary);

@override
String toString() {
  return 'ItemSummary(id: $id, title: $title, platform: $platform, url: $url, topics: $topics, isRecipe: $isRecipe, authorName: $authorName, publishedAt: $publishedAt, createdAt: $createdAt, thumbUrl: $thumbUrl, summary: $summary)';
}


}

/// @nodoc
abstract mixin class $ItemSummaryCopyWith<$Res>  {
  factory $ItemSummaryCopyWith(ItemSummary value, $Res Function(ItemSummary) _then) = _$ItemSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String platform, String url, List<String> topics,@JsonKey(name: 'is_recipe') bool isRecipe,@JsonKey(name: 'author_name') String? authorName,@JsonKey(name: 'published_at') DateTime? publishedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'thumb_url') String? thumbUrl, String? summary
});




}
/// @nodoc
class _$ItemSummaryCopyWithImpl<$Res>
    implements $ItemSummaryCopyWith<$Res> {
  _$ItemSummaryCopyWithImpl(this._self, this._then);

  final ItemSummary _self;
  final $Res Function(ItemSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? platform = null,Object? url = null,Object? topics = null,Object? isRecipe = null,Object? authorName = freezed,Object? publishedAt = freezed,Object? createdAt = null,Object? thumbUrl = freezed,Object? summary = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,topics: null == topics ? _self.topics : topics // ignore: cast_nullable_to_non_nullable
as List<String>,isRecipe: null == isRecipe ? _self.isRecipe : isRecipe // ignore: cast_nullable_to_non_nullable
as bool,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,thumbUrl: freezed == thumbUrl ? _self.thumbUrl : thumbUrl // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemSummary].
extension ItemSummaryPatterns on ItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemSummary value)  $default,){
final _that = this;
switch (_that) {
case _ItemSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String platform,  String url,  List<String> topics, @JsonKey(name: 'is_recipe')  bool isRecipe, @JsonKey(name: 'author_name')  String? authorName, @JsonKey(name: 'published_at')  DateTime? publishedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'thumb_url')  String? thumbUrl,  String? summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
return $default(_that.id,_that.title,_that.platform,_that.url,_that.topics,_that.isRecipe,_that.authorName,_that.publishedAt,_that.createdAt,_that.thumbUrl,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String platform,  String url,  List<String> topics, @JsonKey(name: 'is_recipe')  bool isRecipe, @JsonKey(name: 'author_name')  String? authorName, @JsonKey(name: 'published_at')  DateTime? publishedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'thumb_url')  String? thumbUrl,  String? summary)  $default,) {final _that = this;
switch (_that) {
case _ItemSummary():
return $default(_that.id,_that.title,_that.platform,_that.url,_that.topics,_that.isRecipe,_that.authorName,_that.publishedAt,_that.createdAt,_that.thumbUrl,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String platform,  String url,  List<String> topics, @JsonKey(name: 'is_recipe')  bool isRecipe, @JsonKey(name: 'author_name')  String? authorName, @JsonKey(name: 'published_at')  DateTime? publishedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'thumb_url')  String? thumbUrl,  String? summary)?  $default,) {final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
return $default(_that.id,_that.title,_that.platform,_that.url,_that.topics,_that.isRecipe,_that.authorName,_that.publishedAt,_that.createdAt,_that.thumbUrl,_that.summary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemSummary implements ItemSummary {
  const _ItemSummary({required this.id, required this.title, required this.platform, required this.url, final  List<String> topics = const <String>[], @JsonKey(name: 'is_recipe') this.isRecipe = false, @JsonKey(name: 'author_name') this.authorName, @JsonKey(name: 'published_at') this.publishedAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'thumb_url') this.thumbUrl, this.summary}): _topics = topics;
  factory _ItemSummary.fromJson(Map<String, dynamic> json) => _$ItemSummaryFromJson(json);

@override final  String id;
@override final  String title;
@override final  String platform;
@override final  String url;
 final  List<String> _topics;
@override@JsonKey() List<String> get topics {
  if (_topics is EqualUnmodifiableListView) return _topics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topics);
}

@override@JsonKey(name: 'is_recipe') final  bool isRecipe;
@override@JsonKey(name: 'author_name') final  String? authorName;
@override@JsonKey(name: 'published_at') final  DateTime? publishedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'thumb_url') final  String? thumbUrl;
@override final  String? summary;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemSummaryCopyWith<_ItemSummary> get copyWith => __$ItemSummaryCopyWithImpl<_ItemSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other._topics, _topics)&&(identical(other.isRecipe, isRecipe) || other.isRecipe == isRecipe)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl)&&(identical(other.summary, summary) || other.summary == summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,platform,url,const DeepCollectionEquality().hash(_topics),isRecipe,authorName,publishedAt,createdAt,thumbUrl,summary);

@override
String toString() {
  return 'ItemSummary(id: $id, title: $title, platform: $platform, url: $url, topics: $topics, isRecipe: $isRecipe, authorName: $authorName, publishedAt: $publishedAt, createdAt: $createdAt, thumbUrl: $thumbUrl, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$ItemSummaryCopyWith<$Res> implements $ItemSummaryCopyWith<$Res> {
  factory _$ItemSummaryCopyWith(_ItemSummary value, $Res Function(_ItemSummary) _then) = __$ItemSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String platform, String url, List<String> topics,@JsonKey(name: 'is_recipe') bool isRecipe,@JsonKey(name: 'author_name') String? authorName,@JsonKey(name: 'published_at') DateTime? publishedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'thumb_url') String? thumbUrl, String? summary
});




}
/// @nodoc
class __$ItemSummaryCopyWithImpl<$Res>
    implements _$ItemSummaryCopyWith<$Res> {
  __$ItemSummaryCopyWithImpl(this._self, this._then);

  final _ItemSummary _self;
  final $Res Function(_ItemSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? platform = null,Object? url = null,Object? topics = null,Object? isRecipe = null,Object? authorName = freezed,Object? publishedAt = freezed,Object? createdAt = null,Object? thumbUrl = freezed,Object? summary = freezed,}) {
  return _then(_ItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,topics: null == topics ? _self._topics : topics // ignore: cast_nullable_to_non_nullable
as List<String>,isRecipe: null == isRecipe ? _self.isRecipe : isRecipe // ignore: cast_nullable_to_non_nullable
as bool,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,thumbUrl: freezed == thumbUrl ? _self.thumbUrl : thumbUrl // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PaginatedItems {

 List<ItemSummary> get items;@JsonKey(name: 'next_cursor') String? get nextCursor;
/// Create a copy of PaginatedItems
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedItemsCopyWith<PaginatedItems> get copyWith => _$PaginatedItemsCopyWithImpl<PaginatedItems>(this as PaginatedItems, _$identity);

  /// Serializes this PaginatedItems to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedItems&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),nextCursor);

@override
String toString() {
  return 'PaginatedItems(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class $PaginatedItemsCopyWith<$Res>  {
  factory $PaginatedItemsCopyWith(PaginatedItems value, $Res Function(PaginatedItems) _then) = _$PaginatedItemsCopyWithImpl;
@useResult
$Res call({
 List<ItemSummary> items,@JsonKey(name: 'next_cursor') String? nextCursor
});




}
/// @nodoc
class _$PaginatedItemsCopyWithImpl<$Res>
    implements $PaginatedItemsCopyWith<$Res> {
  _$PaginatedItemsCopyWithImpl(this._self, this._then);

  final PaginatedItems _self;
  final $Res Function(PaginatedItems) _then;

/// Create a copy of PaginatedItems
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedItems].
extension PaginatedItemsPatterns on PaginatedItems {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedItems value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedItems() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedItems value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedItems():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedItems value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedItems() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ItemSummary> items, @JsonKey(name: 'next_cursor')  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedItems() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ItemSummary> items, @JsonKey(name: 'next_cursor')  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _PaginatedItems():
return $default(_that.items,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ItemSummary> items, @JsonKey(name: 'next_cursor')  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedItems() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedItems implements PaginatedItems {
  const _PaginatedItems({required final  List<ItemSummary> items, @JsonKey(name: 'next_cursor') this.nextCursor}): _items = items;
  factory _PaginatedItems.fromJson(Map<String, dynamic> json) => _$PaginatedItemsFromJson(json);

 final  List<ItemSummary> _items;
@override List<ItemSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'next_cursor') final  String? nextCursor;

/// Create a copy of PaginatedItems
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedItemsCopyWith<_PaginatedItems> get copyWith => __$PaginatedItemsCopyWithImpl<_PaginatedItems>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedItemsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedItems&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);

@override
String toString() {
  return 'PaginatedItems(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$PaginatedItemsCopyWith<$Res> implements $PaginatedItemsCopyWith<$Res> {
  factory _$PaginatedItemsCopyWith(_PaginatedItems value, $Res Function(_PaginatedItems) _then) = __$PaginatedItemsCopyWithImpl;
@override @useResult
$Res call({
 List<ItemSummary> items,@JsonKey(name: 'next_cursor') String? nextCursor
});




}
/// @nodoc
class __$PaginatedItemsCopyWithImpl<$Res>
    implements _$PaginatedItemsCopyWith<$Res> {
  __$PaginatedItemsCopyWithImpl(this._self, this._then);

  final _PaginatedItems _self;
  final $Res Function(_PaginatedItems) _then;

/// Create a copy of PaginatedItems
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,}) {
  return _then(_PaginatedItems(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemDetail {

 ItemSummary get item; Map<String, dynamic>? get meta; Map<String, dynamic>? get analysis; Map<String, dynamic>? get recipe;
/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemDetailCopyWith<ItemDetail> get copyWith => _$ItemDetailCopyWithImpl<ItemDetail>(this as ItemDetail, _$identity);

  /// Serializes this ItemDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemDetail&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.meta, meta)&&const DeepCollectionEquality().equals(other.analysis, analysis)&&const DeepCollectionEquality().equals(other.recipe, recipe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(meta),const DeepCollectionEquality().hash(analysis),const DeepCollectionEquality().hash(recipe));

@override
String toString() {
  return 'ItemDetail(item: $item, meta: $meta, analysis: $analysis, recipe: $recipe)';
}


}

/// @nodoc
abstract mixin class $ItemDetailCopyWith<$Res>  {
  factory $ItemDetailCopyWith(ItemDetail value, $Res Function(ItemDetail) _then) = _$ItemDetailCopyWithImpl;
@useResult
$Res call({
 ItemSummary item, Map<String, dynamic>? meta, Map<String, dynamic>? analysis, Map<String, dynamic>? recipe
});


$ItemSummaryCopyWith<$Res> get item;

}
/// @nodoc
class _$ItemDetailCopyWithImpl<$Res>
    implements $ItemDetailCopyWith<$Res> {
  _$ItemDetailCopyWithImpl(this._self, this._then);

  final ItemDetail _self;
  final $Res Function(ItemDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? meta = freezed,Object? analysis = freezed,Object? recipe = freezed,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemSummary,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,recipe: freezed == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<$Res> get item {
  
  return $ItemSummaryCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemDetail].
extension ItemDetailPatterns on ItemDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemDetail value)  $default,){
final _that = this;
switch (_that) {
case _ItemDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemSummary item,  Map<String, dynamic>? meta,  Map<String, dynamic>? analysis,  Map<String, dynamic>? recipe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
return $default(_that.item,_that.meta,_that.analysis,_that.recipe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemSummary item,  Map<String, dynamic>? meta,  Map<String, dynamic>? analysis,  Map<String, dynamic>? recipe)  $default,) {final _that = this;
switch (_that) {
case _ItemDetail():
return $default(_that.item,_that.meta,_that.analysis,_that.recipe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemSummary item,  Map<String, dynamic>? meta,  Map<String, dynamic>? analysis,  Map<String, dynamic>? recipe)?  $default,) {final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
return $default(_that.item,_that.meta,_that.analysis,_that.recipe);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemDetail implements ItemDetail {
  const _ItemDetail({required this.item, final  Map<String, dynamic>? meta, final  Map<String, dynamic>? analysis, final  Map<String, dynamic>? recipe}): _meta = meta,_analysis = analysis,_recipe = recipe;
  factory _ItemDetail.fromJson(Map<String, dynamic> json) => _$ItemDetailFromJson(json);

@override final  ItemSummary item;
 final  Map<String, dynamic>? _meta;
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _analysis;
@override Map<String, dynamic>? get analysis {
  final value = _analysis;
  if (value == null) return null;
  if (_analysis is EqualUnmodifiableMapView) return _analysis;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _recipe;
@override Map<String, dynamic>? get recipe {
  final value = _recipe;
  if (value == null) return null;
  if (_recipe is EqualUnmodifiableMapView) return _recipe;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemDetailCopyWith<_ItemDetail> get copyWith => __$ItemDetailCopyWithImpl<_ItemDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemDetail&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other._meta, _meta)&&const DeepCollectionEquality().equals(other._analysis, _analysis)&&const DeepCollectionEquality().equals(other._recipe, _recipe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_meta),const DeepCollectionEquality().hash(_analysis),const DeepCollectionEquality().hash(_recipe));

@override
String toString() {
  return 'ItemDetail(item: $item, meta: $meta, analysis: $analysis, recipe: $recipe)';
}


}

/// @nodoc
abstract mixin class _$ItemDetailCopyWith<$Res> implements $ItemDetailCopyWith<$Res> {
  factory _$ItemDetailCopyWith(_ItemDetail value, $Res Function(_ItemDetail) _then) = __$ItemDetailCopyWithImpl;
@override @useResult
$Res call({
 ItemSummary item, Map<String, dynamic>? meta, Map<String, dynamic>? analysis, Map<String, dynamic>? recipe
});


@override $ItemSummaryCopyWith<$Res> get item;

}
/// @nodoc
class __$ItemDetailCopyWithImpl<$Res>
    implements _$ItemDetailCopyWith<$Res> {
  __$ItemDetailCopyWithImpl(this._self, this._then);

  final _ItemDetail _self;
  final $Res Function(_ItemDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? meta = freezed,Object? analysis = freezed,Object? recipe = freezed,}) {
  return _then(_ItemDetail(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemSummary,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,analysis: freezed == analysis ? _self._analysis : analysis // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,recipe: freezed == recipe ? _self._recipe : recipe // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<$Res> get item {
  
  return $ItemSummaryCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
