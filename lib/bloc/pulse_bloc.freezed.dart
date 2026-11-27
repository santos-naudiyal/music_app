// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pulse_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PulseEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PulseEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent()';
}


}

/// @nodoc
class $PulseEventCopyWith<$Res>  {
$PulseEventCopyWith(PulseEvent _, $Res Function(PulseEvent) __);
}


/// Adds pattern-matching-related methods to [PulseEvent].
extension PulseEventPatterns on PulseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _PlayFromList value)?  playFromList,TResult Function( _PlayQueueIndex value)?  playQueueIndex,TResult Function( _TogglePlayPause value)?  togglePlayPause,TResult Function( _SeekTo value)?  seekTo,TResult Function( _Next value)?  next,TResult Function( _Previous value)?  previous,TResult Function( _ToggleShuffle value)?  toggleShuffle,TResult Function( _CycleRepeatMode value)?  cycleRepeatMode,TResult Function( _ReorderQueue value)?  reorderQueue,TResult Function( _RemoveFromQueue value)?  removeFromQueue,TResult Function( _ClearUpcoming value)?  clearUpcoming,TResult Function( _ToggleFavourite value)?  toggleFavourite,TResult Function( _AddRecentSearch value)?  addRecentSearch,TResult Function( _RemoveRecentSearch value)?  removeRecentSearch,TResult Function( _ClearRecentSearches value)?  clearRecentSearches,TResult Function( _ToggleTheme value)?  toggleTheme,TResult Function( _PlayerStateChanged value)?  playerStateChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayFromList() when playFromList != null:
return playFromList(_that);case _PlayQueueIndex() when playQueueIndex != null:
return playQueueIndex(_that);case _TogglePlayPause() when togglePlayPause != null:
return togglePlayPause(_that);case _SeekTo() when seekTo != null:
return seekTo(_that);case _Next() when next != null:
return next(_that);case _Previous() when previous != null:
return previous(_that);case _ToggleShuffle() when toggleShuffle != null:
return toggleShuffle(_that);case _CycleRepeatMode() when cycleRepeatMode != null:
return cycleRepeatMode(_that);case _ReorderQueue() when reorderQueue != null:
return reorderQueue(_that);case _RemoveFromQueue() when removeFromQueue != null:
return removeFromQueue(_that);case _ClearUpcoming() when clearUpcoming != null:
return clearUpcoming(_that);case _ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that);case _AddRecentSearch() when addRecentSearch != null:
return addRecentSearch(_that);case _RemoveRecentSearch() when removeRecentSearch != null:
return removeRecentSearch(_that);case _ClearRecentSearches() when clearRecentSearches != null:
return clearRecentSearches(_that);case _ToggleTheme() when toggleTheme != null:
return toggleTheme(_that);case _PlayerStateChanged() when playerStateChanged != null:
return playerStateChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _PlayFromList value)  playFromList,required TResult Function( _PlayQueueIndex value)  playQueueIndex,required TResult Function( _TogglePlayPause value)  togglePlayPause,required TResult Function( _SeekTo value)  seekTo,required TResult Function( _Next value)  next,required TResult Function( _Previous value)  previous,required TResult Function( _ToggleShuffle value)  toggleShuffle,required TResult Function( _CycleRepeatMode value)  cycleRepeatMode,required TResult Function( _ReorderQueue value)  reorderQueue,required TResult Function( _RemoveFromQueue value)  removeFromQueue,required TResult Function( _ClearUpcoming value)  clearUpcoming,required TResult Function( _ToggleFavourite value)  toggleFavourite,required TResult Function( _AddRecentSearch value)  addRecentSearch,required TResult Function( _RemoveRecentSearch value)  removeRecentSearch,required TResult Function( _ClearRecentSearches value)  clearRecentSearches,required TResult Function( _ToggleTheme value)  toggleTheme,required TResult Function( _PlayerStateChanged value)  playerStateChanged,}){
final _that = this;
switch (_that) {
case _PlayFromList():
return playFromList(_that);case _PlayQueueIndex():
return playQueueIndex(_that);case _TogglePlayPause():
return togglePlayPause(_that);case _SeekTo():
return seekTo(_that);case _Next():
return next(_that);case _Previous():
return previous(_that);case _ToggleShuffle():
return toggleShuffle(_that);case _CycleRepeatMode():
return cycleRepeatMode(_that);case _ReorderQueue():
return reorderQueue(_that);case _RemoveFromQueue():
return removeFromQueue(_that);case _ClearUpcoming():
return clearUpcoming(_that);case _ToggleFavourite():
return toggleFavourite(_that);case _AddRecentSearch():
return addRecentSearch(_that);case _RemoveRecentSearch():
return removeRecentSearch(_that);case _ClearRecentSearches():
return clearRecentSearches(_that);case _ToggleTheme():
return toggleTheme(_that);case _PlayerStateChanged():
return playerStateChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _PlayFromList value)?  playFromList,TResult? Function( _PlayQueueIndex value)?  playQueueIndex,TResult? Function( _TogglePlayPause value)?  togglePlayPause,TResult? Function( _SeekTo value)?  seekTo,TResult? Function( _Next value)?  next,TResult? Function( _Previous value)?  previous,TResult? Function( _ToggleShuffle value)?  toggleShuffle,TResult? Function( _CycleRepeatMode value)?  cycleRepeatMode,TResult? Function( _ReorderQueue value)?  reorderQueue,TResult? Function( _RemoveFromQueue value)?  removeFromQueue,TResult? Function( _ClearUpcoming value)?  clearUpcoming,TResult? Function( _ToggleFavourite value)?  toggleFavourite,TResult? Function( _AddRecentSearch value)?  addRecentSearch,TResult? Function( _RemoveRecentSearch value)?  removeRecentSearch,TResult? Function( _ClearRecentSearches value)?  clearRecentSearches,TResult? Function( _ToggleTheme value)?  toggleTheme,TResult? Function( _PlayerStateChanged value)?  playerStateChanged,}){
final _that = this;
switch (_that) {
case _PlayFromList() when playFromList != null:
return playFromList(_that);case _PlayQueueIndex() when playQueueIndex != null:
return playQueueIndex(_that);case _TogglePlayPause() when togglePlayPause != null:
return togglePlayPause(_that);case _SeekTo() when seekTo != null:
return seekTo(_that);case _Next() when next != null:
return next(_that);case _Previous() when previous != null:
return previous(_that);case _ToggleShuffle() when toggleShuffle != null:
return toggleShuffle(_that);case _CycleRepeatMode() when cycleRepeatMode != null:
return cycleRepeatMode(_that);case _ReorderQueue() when reorderQueue != null:
return reorderQueue(_that);case _RemoveFromQueue() when removeFromQueue != null:
return removeFromQueue(_that);case _ClearUpcoming() when clearUpcoming != null:
return clearUpcoming(_that);case _ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that);case _AddRecentSearch() when addRecentSearch != null:
return addRecentSearch(_that);case _RemoveRecentSearch() when removeRecentSearch != null:
return removeRecentSearch(_that);case _ClearRecentSearches() when clearRecentSearches != null:
return clearRecentSearches(_that);case _ToggleTheme() when toggleTheme != null:
return toggleTheme(_that);case _PlayerStateChanged() when playerStateChanged != null:
return playerStateChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<Track> tracks,  int index,  String sourceName)?  playFromList,TResult Function( int index)?  playQueueIndex,TResult Function()?  togglePlayPause,TResult Function( Duration position)?  seekTo,TResult Function()?  next,TResult Function()?  previous,TResult Function()?  toggleShuffle,TResult Function()?  cycleRepeatMode,TResult Function( int oldIndex,  int newIndex)?  reorderQueue,TResult Function( int index)?  removeFromQueue,TResult Function()?  clearUpcoming,TResult Function( Track track)?  toggleFavourite,TResult Function( String query)?  addRecentSearch,TResult Function( String query)?  removeRecentSearch,TResult Function()?  clearRecentSearches,TResult Function()?  toggleTheme,TResult Function( bool isPlaying,  bool isBuffering,  bool isCompleted)?  playerStateChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayFromList() when playFromList != null:
return playFromList(_that.tracks,_that.index,_that.sourceName);case _PlayQueueIndex() when playQueueIndex != null:
return playQueueIndex(_that.index);case _TogglePlayPause() when togglePlayPause != null:
return togglePlayPause();case _SeekTo() when seekTo != null:
return seekTo(_that.position);case _Next() when next != null:
return next();case _Previous() when previous != null:
return previous();case _ToggleShuffle() when toggleShuffle != null:
return toggleShuffle();case _CycleRepeatMode() when cycleRepeatMode != null:
return cycleRepeatMode();case _ReorderQueue() when reorderQueue != null:
return reorderQueue(_that.oldIndex,_that.newIndex);case _RemoveFromQueue() when removeFromQueue != null:
return removeFromQueue(_that.index);case _ClearUpcoming() when clearUpcoming != null:
return clearUpcoming();case _ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that.track);case _AddRecentSearch() when addRecentSearch != null:
return addRecentSearch(_that.query);case _RemoveRecentSearch() when removeRecentSearch != null:
return removeRecentSearch(_that.query);case _ClearRecentSearches() when clearRecentSearches != null:
return clearRecentSearches();case _ToggleTheme() when toggleTheme != null:
return toggleTheme();case _PlayerStateChanged() when playerStateChanged != null:
return playerStateChanged(_that.isPlaying,_that.isBuffering,_that.isCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<Track> tracks,  int index,  String sourceName)  playFromList,required TResult Function( int index)  playQueueIndex,required TResult Function()  togglePlayPause,required TResult Function( Duration position)  seekTo,required TResult Function()  next,required TResult Function()  previous,required TResult Function()  toggleShuffle,required TResult Function()  cycleRepeatMode,required TResult Function( int oldIndex,  int newIndex)  reorderQueue,required TResult Function( int index)  removeFromQueue,required TResult Function()  clearUpcoming,required TResult Function( Track track)  toggleFavourite,required TResult Function( String query)  addRecentSearch,required TResult Function( String query)  removeRecentSearch,required TResult Function()  clearRecentSearches,required TResult Function()  toggleTheme,required TResult Function( bool isPlaying,  bool isBuffering,  bool isCompleted)  playerStateChanged,}) {final _that = this;
switch (_that) {
case _PlayFromList():
return playFromList(_that.tracks,_that.index,_that.sourceName);case _PlayQueueIndex():
return playQueueIndex(_that.index);case _TogglePlayPause():
return togglePlayPause();case _SeekTo():
return seekTo(_that.position);case _Next():
return next();case _Previous():
return previous();case _ToggleShuffle():
return toggleShuffle();case _CycleRepeatMode():
return cycleRepeatMode();case _ReorderQueue():
return reorderQueue(_that.oldIndex,_that.newIndex);case _RemoveFromQueue():
return removeFromQueue(_that.index);case _ClearUpcoming():
return clearUpcoming();case _ToggleFavourite():
return toggleFavourite(_that.track);case _AddRecentSearch():
return addRecentSearch(_that.query);case _RemoveRecentSearch():
return removeRecentSearch(_that.query);case _ClearRecentSearches():
return clearRecentSearches();case _ToggleTheme():
return toggleTheme();case _PlayerStateChanged():
return playerStateChanged(_that.isPlaying,_that.isBuffering,_that.isCompleted);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<Track> tracks,  int index,  String sourceName)?  playFromList,TResult? Function( int index)?  playQueueIndex,TResult? Function()?  togglePlayPause,TResult? Function( Duration position)?  seekTo,TResult? Function()?  next,TResult? Function()?  previous,TResult? Function()?  toggleShuffle,TResult? Function()?  cycleRepeatMode,TResult? Function( int oldIndex,  int newIndex)?  reorderQueue,TResult? Function( int index)?  removeFromQueue,TResult? Function()?  clearUpcoming,TResult? Function( Track track)?  toggleFavourite,TResult? Function( String query)?  addRecentSearch,TResult? Function( String query)?  removeRecentSearch,TResult? Function()?  clearRecentSearches,TResult? Function()?  toggleTheme,TResult? Function( bool isPlaying,  bool isBuffering,  bool isCompleted)?  playerStateChanged,}) {final _that = this;
switch (_that) {
case _PlayFromList() when playFromList != null:
return playFromList(_that.tracks,_that.index,_that.sourceName);case _PlayQueueIndex() when playQueueIndex != null:
return playQueueIndex(_that.index);case _TogglePlayPause() when togglePlayPause != null:
return togglePlayPause();case _SeekTo() when seekTo != null:
return seekTo(_that.position);case _Next() when next != null:
return next();case _Previous() when previous != null:
return previous();case _ToggleShuffle() when toggleShuffle != null:
return toggleShuffle();case _CycleRepeatMode() when cycleRepeatMode != null:
return cycleRepeatMode();case _ReorderQueue() when reorderQueue != null:
return reorderQueue(_that.oldIndex,_that.newIndex);case _RemoveFromQueue() when removeFromQueue != null:
return removeFromQueue(_that.index);case _ClearUpcoming() when clearUpcoming != null:
return clearUpcoming();case _ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that.track);case _AddRecentSearch() when addRecentSearch != null:
return addRecentSearch(_that.query);case _RemoveRecentSearch() when removeRecentSearch != null:
return removeRecentSearch(_that.query);case _ClearRecentSearches() when clearRecentSearches != null:
return clearRecentSearches();case _ToggleTheme() when toggleTheme != null:
return toggleTheme();case _PlayerStateChanged() when playerStateChanged != null:
return playerStateChanged(_that.isPlaying,_that.isBuffering,_that.isCompleted);case _:
  return null;

}
}

}

/// @nodoc


class _PlayFromList with DiagnosticableTreeMixin implements PulseEvent {
  const _PlayFromList({required final  List<Track> tracks, required this.index, required this.sourceName}): _tracks = tracks;
  

 final  List<Track> _tracks;
 List<Track> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  int index;
 final  String sourceName;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayFromListCopyWith<_PlayFromList> get copyWith => __$PlayFromListCopyWithImpl<_PlayFromList>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.playFromList'))
    ..add(DiagnosticsProperty('tracks', tracks))..add(DiagnosticsProperty('index', index))..add(DiagnosticsProperty('sourceName', sourceName));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayFromList&&const DeepCollectionEquality().equals(other._tracks, _tracks)&&(identical(other.index, index) || other.index == index)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tracks),index,sourceName);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.playFromList(tracks: $tracks, index: $index, sourceName: $sourceName)';
}


}

/// @nodoc
abstract mixin class _$PlayFromListCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$PlayFromListCopyWith(_PlayFromList value, $Res Function(_PlayFromList) _then) = __$PlayFromListCopyWithImpl;
@useResult
$Res call({
 List<Track> tracks, int index, String sourceName
});




}
/// @nodoc
class __$PlayFromListCopyWithImpl<$Res>
    implements _$PlayFromListCopyWith<$Res> {
  __$PlayFromListCopyWithImpl(this._self, this._then);

  final _PlayFromList _self;
  final $Res Function(_PlayFromList) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tracks = null,Object? index = null,Object? sourceName = null,}) {
  return _then(_PlayFromList(
tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<Track>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PlayQueueIndex with DiagnosticableTreeMixin implements PulseEvent {
  const _PlayQueueIndex(this.index);
  

 final  int index;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayQueueIndexCopyWith<_PlayQueueIndex> get copyWith => __$PlayQueueIndexCopyWithImpl<_PlayQueueIndex>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.playQueueIndex'))
    ..add(DiagnosticsProperty('index', index));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayQueueIndex&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.playQueueIndex(index: $index)';
}


}

/// @nodoc
abstract mixin class _$PlayQueueIndexCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$PlayQueueIndexCopyWith(_PlayQueueIndex value, $Res Function(_PlayQueueIndex) _then) = __$PlayQueueIndexCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$PlayQueueIndexCopyWithImpl<$Res>
    implements _$PlayQueueIndexCopyWith<$Res> {
  __$PlayQueueIndexCopyWithImpl(this._self, this._then);

  final _PlayQueueIndex _self;
  final $Res Function(_PlayQueueIndex) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_PlayQueueIndex(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _TogglePlayPause with DiagnosticableTreeMixin implements PulseEvent {
  const _TogglePlayPause();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.togglePlayPause'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TogglePlayPause);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.togglePlayPause()';
}


}




/// @nodoc


class _SeekTo with DiagnosticableTreeMixin implements PulseEvent {
  const _SeekTo(this.position);
  

 final  Duration position;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeekToCopyWith<_SeekTo> get copyWith => __$SeekToCopyWithImpl<_SeekTo>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.seekTo'))
    ..add(DiagnosticsProperty('position', position));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeekTo&&(identical(other.position, position) || other.position == position));
}


@override
int get hashCode => Object.hash(runtimeType,position);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.seekTo(position: $position)';
}


}

/// @nodoc
abstract mixin class _$SeekToCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$SeekToCopyWith(_SeekTo value, $Res Function(_SeekTo) _then) = __$SeekToCopyWithImpl;
@useResult
$Res call({
 Duration position
});




}
/// @nodoc
class __$SeekToCopyWithImpl<$Res>
    implements _$SeekToCopyWith<$Res> {
  __$SeekToCopyWithImpl(this._self, this._then);

  final _SeekTo _self;
  final $Res Function(_SeekTo) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? position = null,}) {
  return _then(_SeekTo(
null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class _Next with DiagnosticableTreeMixin implements PulseEvent {
  const _Next();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.next'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Next);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.next()';
}


}




/// @nodoc


class _Previous with DiagnosticableTreeMixin implements PulseEvent {
  const _Previous();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.previous'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Previous);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.previous()';
}


}




/// @nodoc


class _ToggleShuffle with DiagnosticableTreeMixin implements PulseEvent {
  const _ToggleShuffle();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.toggleShuffle'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleShuffle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.toggleShuffle()';
}


}




/// @nodoc


class _CycleRepeatMode with DiagnosticableTreeMixin implements PulseEvent {
  const _CycleRepeatMode();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.cycleRepeatMode'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CycleRepeatMode);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.cycleRepeatMode()';
}


}




/// @nodoc


class _ReorderQueue with DiagnosticableTreeMixin implements PulseEvent {
  const _ReorderQueue({required this.oldIndex, required this.newIndex});
  

 final  int oldIndex;
 final  int newIndex;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReorderQueueCopyWith<_ReorderQueue> get copyWith => __$ReorderQueueCopyWithImpl<_ReorderQueue>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.reorderQueue'))
    ..add(DiagnosticsProperty('oldIndex', oldIndex))..add(DiagnosticsProperty('newIndex', newIndex));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReorderQueue&&(identical(other.oldIndex, oldIndex) || other.oldIndex == oldIndex)&&(identical(other.newIndex, newIndex) || other.newIndex == newIndex));
}


@override
int get hashCode => Object.hash(runtimeType,oldIndex,newIndex);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.reorderQueue(oldIndex: $oldIndex, newIndex: $newIndex)';
}


}

/// @nodoc
abstract mixin class _$ReorderQueueCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$ReorderQueueCopyWith(_ReorderQueue value, $Res Function(_ReorderQueue) _then) = __$ReorderQueueCopyWithImpl;
@useResult
$Res call({
 int oldIndex, int newIndex
});




}
/// @nodoc
class __$ReorderQueueCopyWithImpl<$Res>
    implements _$ReorderQueueCopyWith<$Res> {
  __$ReorderQueueCopyWithImpl(this._self, this._then);

  final _ReorderQueue _self;
  final $Res Function(_ReorderQueue) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? oldIndex = null,Object? newIndex = null,}) {
  return _then(_ReorderQueue(
oldIndex: null == oldIndex ? _self.oldIndex : oldIndex // ignore: cast_nullable_to_non_nullable
as int,newIndex: null == newIndex ? _self.newIndex : newIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _RemoveFromQueue with DiagnosticableTreeMixin implements PulseEvent {
  const _RemoveFromQueue(this.index);
  

 final  int index;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveFromQueueCopyWith<_RemoveFromQueue> get copyWith => __$RemoveFromQueueCopyWithImpl<_RemoveFromQueue>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.removeFromQueue'))
    ..add(DiagnosticsProperty('index', index));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveFromQueue&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.removeFromQueue(index: $index)';
}


}

/// @nodoc
abstract mixin class _$RemoveFromQueueCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$RemoveFromQueueCopyWith(_RemoveFromQueue value, $Res Function(_RemoveFromQueue) _then) = __$RemoveFromQueueCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$RemoveFromQueueCopyWithImpl<$Res>
    implements _$RemoveFromQueueCopyWith<$Res> {
  __$RemoveFromQueueCopyWithImpl(this._self, this._then);

  final _RemoveFromQueue _self;
  final $Res Function(_RemoveFromQueue) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_RemoveFromQueue(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ClearUpcoming with DiagnosticableTreeMixin implements PulseEvent {
  const _ClearUpcoming();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.clearUpcoming'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearUpcoming);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.clearUpcoming()';
}


}




/// @nodoc


class _ToggleFavourite with DiagnosticableTreeMixin implements PulseEvent {
  const _ToggleFavourite(this.track);
  

 final  Track track;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleFavouriteCopyWith<_ToggleFavourite> get copyWith => __$ToggleFavouriteCopyWithImpl<_ToggleFavourite>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.toggleFavourite'))
    ..add(DiagnosticsProperty('track', track));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleFavourite&&(identical(other.track, track) || other.track == track));
}


@override
int get hashCode => Object.hash(runtimeType,track);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.toggleFavourite(track: $track)';
}


}

/// @nodoc
abstract mixin class _$ToggleFavouriteCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$ToggleFavouriteCopyWith(_ToggleFavourite value, $Res Function(_ToggleFavourite) _then) = __$ToggleFavouriteCopyWithImpl;
@useResult
$Res call({
 Track track
});




}
/// @nodoc
class __$ToggleFavouriteCopyWithImpl<$Res>
    implements _$ToggleFavouriteCopyWith<$Res> {
  __$ToggleFavouriteCopyWithImpl(this._self, this._then);

  final _ToggleFavourite _self;
  final $Res Function(_ToggleFavourite) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? track = null,}) {
  return _then(_ToggleFavourite(
null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as Track,
  ));
}


}

/// @nodoc


class _AddRecentSearch with DiagnosticableTreeMixin implements PulseEvent {
  const _AddRecentSearch(this.query);
  

 final  String query;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddRecentSearchCopyWith<_AddRecentSearch> get copyWith => __$AddRecentSearchCopyWithImpl<_AddRecentSearch>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.addRecentSearch'))
    ..add(DiagnosticsProperty('query', query));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddRecentSearch&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.addRecentSearch(query: $query)';
}


}

/// @nodoc
abstract mixin class _$AddRecentSearchCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$AddRecentSearchCopyWith(_AddRecentSearch value, $Res Function(_AddRecentSearch) _then) = __$AddRecentSearchCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$AddRecentSearchCopyWithImpl<$Res>
    implements _$AddRecentSearchCopyWith<$Res> {
  __$AddRecentSearchCopyWithImpl(this._self, this._then);

  final _AddRecentSearch _self;
  final $Res Function(_AddRecentSearch) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_AddRecentSearch(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoveRecentSearch with DiagnosticableTreeMixin implements PulseEvent {
  const _RemoveRecentSearch(this.query);
  

 final  String query;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveRecentSearchCopyWith<_RemoveRecentSearch> get copyWith => __$RemoveRecentSearchCopyWithImpl<_RemoveRecentSearch>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.removeRecentSearch'))
    ..add(DiagnosticsProperty('query', query));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveRecentSearch&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.removeRecentSearch(query: $query)';
}


}

/// @nodoc
abstract mixin class _$RemoveRecentSearchCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$RemoveRecentSearchCopyWith(_RemoveRecentSearch value, $Res Function(_RemoveRecentSearch) _then) = __$RemoveRecentSearchCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$RemoveRecentSearchCopyWithImpl<$Res>
    implements _$RemoveRecentSearchCopyWith<$Res> {
  __$RemoveRecentSearchCopyWithImpl(this._self, this._then);

  final _RemoveRecentSearch _self;
  final $Res Function(_RemoveRecentSearch) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_RemoveRecentSearch(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearRecentSearches with DiagnosticableTreeMixin implements PulseEvent {
  const _ClearRecentSearches();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.clearRecentSearches'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearRecentSearches);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.clearRecentSearches()';
}


}




/// @nodoc


class _ToggleTheme with DiagnosticableTreeMixin implements PulseEvent {
  const _ToggleTheme();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.toggleTheme'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleTheme);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.toggleTheme()';
}


}




/// @nodoc


class _PlayerStateChanged with DiagnosticableTreeMixin implements PulseEvent {
  const _PlayerStateChanged({required this.isPlaying, required this.isBuffering, required this.isCompleted});
  

 final  bool isPlaying;
 final  bool isBuffering;
 final  bool isCompleted;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerStateChangedCopyWith<_PlayerStateChanged> get copyWith => __$PlayerStateChangedCopyWithImpl<_PlayerStateChanged>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseEvent.playerStateChanged'))
    ..add(DiagnosticsProperty('isPlaying', isPlaying))..add(DiagnosticsProperty('isBuffering', isBuffering))..add(DiagnosticsProperty('isCompleted', isCompleted));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerStateChanged&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.isBuffering, isBuffering) || other.isBuffering == isBuffering)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,isPlaying,isBuffering,isCompleted);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseEvent.playerStateChanged(isPlaying: $isPlaying, isBuffering: $isBuffering, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class _$PlayerStateChangedCopyWith<$Res> implements $PulseEventCopyWith<$Res> {
  factory _$PlayerStateChangedCopyWith(_PlayerStateChanged value, $Res Function(_PlayerStateChanged) _then) = __$PlayerStateChangedCopyWithImpl;
@useResult
$Res call({
 bool isPlaying, bool isBuffering, bool isCompleted
});




}
/// @nodoc
class __$PlayerStateChangedCopyWithImpl<$Res>
    implements _$PlayerStateChangedCopyWith<$Res> {
  __$PlayerStateChangedCopyWithImpl(this._self, this._then);

  final _PlayerStateChanged _self;
  final $Res Function(_PlayerStateChanged) _then;

/// Create a copy of PulseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isPlaying = null,Object? isBuffering = null,Object? isCompleted = null,}) {
  return _then(_PlayerStateChanged(
isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,isBuffering: null == isBuffering ? _self.isBuffering : isBuffering // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PulseState implements DiagnosticableTreeMixin {

 List<Track> get favourites; List<String> get recentSearches; bool get isDarkMode; Track? get currentTrack; List<Track> get queue; int get currentIndex; bool get isShuffled; RepeatMode get repeatMode; String get queueSource; bool get isPlaying; bool get isBuffering; String? get playbackError;
/// Create a copy of PulseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PulseStateCopyWith<PulseState> get copyWith => _$PulseStateCopyWithImpl<PulseState>(this as PulseState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseState'))
    ..add(DiagnosticsProperty('favourites', favourites))..add(DiagnosticsProperty('recentSearches', recentSearches))..add(DiagnosticsProperty('isDarkMode', isDarkMode))..add(DiagnosticsProperty('currentTrack', currentTrack))..add(DiagnosticsProperty('queue', queue))..add(DiagnosticsProperty('currentIndex', currentIndex))..add(DiagnosticsProperty('isShuffled', isShuffled))..add(DiagnosticsProperty('repeatMode', repeatMode))..add(DiagnosticsProperty('queueSource', queueSource))..add(DiagnosticsProperty('isPlaying', isPlaying))..add(DiagnosticsProperty('isBuffering', isBuffering))..add(DiagnosticsProperty('playbackError', playbackError));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PulseState&&const DeepCollectionEquality().equals(other.favourites, favourites)&&const DeepCollectionEquality().equals(other.recentSearches, recentSearches)&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.currentTrack, currentTrack) || other.currentTrack == currentTrack)&&const DeepCollectionEquality().equals(other.queue, queue)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&(identical(other.isShuffled, isShuffled) || other.isShuffled == isShuffled)&&(identical(other.repeatMode, repeatMode) || other.repeatMode == repeatMode)&&(identical(other.queueSource, queueSource) || other.queueSource == queueSource)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.isBuffering, isBuffering) || other.isBuffering == isBuffering)&&(identical(other.playbackError, playbackError) || other.playbackError == playbackError));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(favourites),const DeepCollectionEquality().hash(recentSearches),isDarkMode,currentTrack,const DeepCollectionEquality().hash(queue),currentIndex,isShuffled,repeatMode,queueSource,isPlaying,isBuffering,playbackError);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseState(favourites: $favourites, recentSearches: $recentSearches, isDarkMode: $isDarkMode, currentTrack: $currentTrack, queue: $queue, currentIndex: $currentIndex, isShuffled: $isShuffled, repeatMode: $repeatMode, queueSource: $queueSource, isPlaying: $isPlaying, isBuffering: $isBuffering, playbackError: $playbackError)';
}


}

/// @nodoc
abstract mixin class $PulseStateCopyWith<$Res>  {
  factory $PulseStateCopyWith(PulseState value, $Res Function(PulseState) _then) = _$PulseStateCopyWithImpl;
@useResult
$Res call({
 List<Track> favourites, List<String> recentSearches, bool isDarkMode, Track? currentTrack, List<Track> queue, int currentIndex, bool isShuffled, RepeatMode repeatMode, String queueSource, bool isPlaying, bool isBuffering, String? playbackError
});




}
/// @nodoc
class _$PulseStateCopyWithImpl<$Res>
    implements $PulseStateCopyWith<$Res> {
  _$PulseStateCopyWithImpl(this._self, this._then);

  final PulseState _self;
  final $Res Function(PulseState) _then;

/// Create a copy of PulseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favourites = null,Object? recentSearches = null,Object? isDarkMode = null,Object? currentTrack = freezed,Object? queue = null,Object? currentIndex = null,Object? isShuffled = null,Object? repeatMode = null,Object? queueSource = null,Object? isPlaying = null,Object? isBuffering = null,Object? playbackError = freezed,}) {
  return _then(_self.copyWith(
favourites: null == favourites ? _self.favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<Track>,recentSearches: null == recentSearches ? _self.recentSearches : recentSearches // ignore: cast_nullable_to_non_nullable
as List<String>,isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,currentTrack: freezed == currentTrack ? _self.currentTrack : currentTrack // ignore: cast_nullable_to_non_nullable
as Track?,queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<Track>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,isShuffled: null == isShuffled ? _self.isShuffled : isShuffled // ignore: cast_nullable_to_non_nullable
as bool,repeatMode: null == repeatMode ? _self.repeatMode : repeatMode // ignore: cast_nullable_to_non_nullable
as RepeatMode,queueSource: null == queueSource ? _self.queueSource : queueSource // ignore: cast_nullable_to_non_nullable
as String,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,isBuffering: null == isBuffering ? _self.isBuffering : isBuffering // ignore: cast_nullable_to_non_nullable
as bool,playbackError: freezed == playbackError ? _self.playbackError : playbackError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PulseState].
extension PulseStatePatterns on PulseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PulseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PulseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PulseState value)  $default,){
final _that = this;
switch (_that) {
case _PulseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PulseState value)?  $default,){
final _that = this;
switch (_that) {
case _PulseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Track> favourites,  List<String> recentSearches,  bool isDarkMode,  Track? currentTrack,  List<Track> queue,  int currentIndex,  bool isShuffled,  RepeatMode repeatMode,  String queueSource,  bool isPlaying,  bool isBuffering,  String? playbackError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PulseState() when $default != null:
return $default(_that.favourites,_that.recentSearches,_that.isDarkMode,_that.currentTrack,_that.queue,_that.currentIndex,_that.isShuffled,_that.repeatMode,_that.queueSource,_that.isPlaying,_that.isBuffering,_that.playbackError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Track> favourites,  List<String> recentSearches,  bool isDarkMode,  Track? currentTrack,  List<Track> queue,  int currentIndex,  bool isShuffled,  RepeatMode repeatMode,  String queueSource,  bool isPlaying,  bool isBuffering,  String? playbackError)  $default,) {final _that = this;
switch (_that) {
case _PulseState():
return $default(_that.favourites,_that.recentSearches,_that.isDarkMode,_that.currentTrack,_that.queue,_that.currentIndex,_that.isShuffled,_that.repeatMode,_that.queueSource,_that.isPlaying,_that.isBuffering,_that.playbackError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Track> favourites,  List<String> recentSearches,  bool isDarkMode,  Track? currentTrack,  List<Track> queue,  int currentIndex,  bool isShuffled,  RepeatMode repeatMode,  String queueSource,  bool isPlaying,  bool isBuffering,  String? playbackError)?  $default,) {final _that = this;
switch (_that) {
case _PulseState() when $default != null:
return $default(_that.favourites,_that.recentSearches,_that.isDarkMode,_that.currentTrack,_that.queue,_that.currentIndex,_that.isShuffled,_that.repeatMode,_that.queueSource,_that.isPlaying,_that.isBuffering,_that.playbackError);case _:
  return null;

}
}

}

/// @nodoc


class _PulseState extends PulseState with DiagnosticableTreeMixin {
  const _PulseState({final  List<Track> favourites = const [], final  List<String> recentSearches = const [], this.isDarkMode = true, this.currentTrack, final  List<Track> queue = const [], this.currentIndex = -1, this.isShuffled = false, this.repeatMode = RepeatMode.off, this.queueSource = 'Discover', this.isPlaying = false, this.isBuffering = false, this.playbackError}): _favourites = favourites,_recentSearches = recentSearches,_queue = queue,super._();
  

 final  List<Track> _favourites;
@override@JsonKey() List<Track> get favourites {
  if (_favourites is EqualUnmodifiableListView) return _favourites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favourites);
}

 final  List<String> _recentSearches;
@override@JsonKey() List<String> get recentSearches {
  if (_recentSearches is EqualUnmodifiableListView) return _recentSearches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentSearches);
}

@override@JsonKey() final  bool isDarkMode;
@override final  Track? currentTrack;
 final  List<Track> _queue;
@override@JsonKey() List<Track> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}

@override@JsonKey() final  int currentIndex;
@override@JsonKey() final  bool isShuffled;
@override@JsonKey() final  RepeatMode repeatMode;
@override@JsonKey() final  String queueSource;
@override@JsonKey() final  bool isPlaying;
@override@JsonKey() final  bool isBuffering;
@override final  String? playbackError;

/// Create a copy of PulseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PulseStateCopyWith<_PulseState> get copyWith => __$PulseStateCopyWithImpl<_PulseState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PulseState'))
    ..add(DiagnosticsProperty('favourites', favourites))..add(DiagnosticsProperty('recentSearches', recentSearches))..add(DiagnosticsProperty('isDarkMode', isDarkMode))..add(DiagnosticsProperty('currentTrack', currentTrack))..add(DiagnosticsProperty('queue', queue))..add(DiagnosticsProperty('currentIndex', currentIndex))..add(DiagnosticsProperty('isShuffled', isShuffled))..add(DiagnosticsProperty('repeatMode', repeatMode))..add(DiagnosticsProperty('queueSource', queueSource))..add(DiagnosticsProperty('isPlaying', isPlaying))..add(DiagnosticsProperty('isBuffering', isBuffering))..add(DiagnosticsProperty('playbackError', playbackError));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PulseState&&const DeepCollectionEquality().equals(other._favourites, _favourites)&&const DeepCollectionEquality().equals(other._recentSearches, _recentSearches)&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.currentTrack, currentTrack) || other.currentTrack == currentTrack)&&const DeepCollectionEquality().equals(other._queue, _queue)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&(identical(other.isShuffled, isShuffled) || other.isShuffled == isShuffled)&&(identical(other.repeatMode, repeatMode) || other.repeatMode == repeatMode)&&(identical(other.queueSource, queueSource) || other.queueSource == queueSource)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.isBuffering, isBuffering) || other.isBuffering == isBuffering)&&(identical(other.playbackError, playbackError) || other.playbackError == playbackError));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_favourites),const DeepCollectionEquality().hash(_recentSearches),isDarkMode,currentTrack,const DeepCollectionEquality().hash(_queue),currentIndex,isShuffled,repeatMode,queueSource,isPlaying,isBuffering,playbackError);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PulseState(favourites: $favourites, recentSearches: $recentSearches, isDarkMode: $isDarkMode, currentTrack: $currentTrack, queue: $queue, currentIndex: $currentIndex, isShuffled: $isShuffled, repeatMode: $repeatMode, queueSource: $queueSource, isPlaying: $isPlaying, isBuffering: $isBuffering, playbackError: $playbackError)';
}


}

/// @nodoc
abstract mixin class _$PulseStateCopyWith<$Res> implements $PulseStateCopyWith<$Res> {
  factory _$PulseStateCopyWith(_PulseState value, $Res Function(_PulseState) _then) = __$PulseStateCopyWithImpl;
@override @useResult
$Res call({
 List<Track> favourites, List<String> recentSearches, bool isDarkMode, Track? currentTrack, List<Track> queue, int currentIndex, bool isShuffled, RepeatMode repeatMode, String queueSource, bool isPlaying, bool isBuffering, String? playbackError
});




}
/// @nodoc
class __$PulseStateCopyWithImpl<$Res>
    implements _$PulseStateCopyWith<$Res> {
  __$PulseStateCopyWithImpl(this._self, this._then);

  final _PulseState _self;
  final $Res Function(_PulseState) _then;

/// Create a copy of PulseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favourites = null,Object? recentSearches = null,Object? isDarkMode = null,Object? currentTrack = freezed,Object? queue = null,Object? currentIndex = null,Object? isShuffled = null,Object? repeatMode = null,Object? queueSource = null,Object? isPlaying = null,Object? isBuffering = null,Object? playbackError = freezed,}) {
  return _then(_PulseState(
favourites: null == favourites ? _self._favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<Track>,recentSearches: null == recentSearches ? _self._recentSearches : recentSearches // ignore: cast_nullable_to_non_nullable
as List<String>,isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,currentTrack: freezed == currentTrack ? _self.currentTrack : currentTrack // ignore: cast_nullable_to_non_nullable
as Track?,queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<Track>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,isShuffled: null == isShuffled ? _self.isShuffled : isShuffled // ignore: cast_nullable_to_non_nullable
as bool,repeatMode: null == repeatMode ? _self.repeatMode : repeatMode // ignore: cast_nullable_to_non_nullable
as RepeatMode,queueSource: null == queueSource ? _self.queueSource : queueSource // ignore: cast_nullable_to_non_nullable
as String,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,isBuffering: null == isBuffering ? _self.isBuffering : isBuffering // ignore: cast_nullable_to_non_nullable
as bool,playbackError: freezed == playbackError ? _self.playbackError : playbackError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
