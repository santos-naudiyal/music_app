class Track {
  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artworkUrl,
    this.previewUrl,
    this.trackTimeMillis = 30000,
    this.isExplicit = false,
    this.genre = '',
  });

  final int id;
  final String title;
  final String artist;
  final String album;
  final String artworkUrl;
  final String? previewUrl;
  final int trackTimeMillis;
  final bool isExplicit;
  final String genre;

  static const Duration maxPreviewDuration = Duration(seconds: 30);

  bool get hasPreview => previewUrl != null && previewUrl!.trim().isNotEmpty;

  String get highResArtworkUrl {
    if (artworkUrl.isEmpty) return '';
    return artworkUrl.replaceAll('100x100bb', '600x600bb');
  }

  Duration get duration {
    if (trackTimeMillis <= 0) return maxPreviewDuration;
    final ms = trackTimeMillis > 30000 ? 30000 : trackTimeMillis;
    return Duration(milliseconds: ms);
  }

  factory Track.fromJson(Map<String, dynamic> json) {
    final rawPreview = json['previewUrl'] as String?;
    final cleanPreview = (rawPreview != null && rawPreview.trim().isNotEmpty)
        ? rawPreview
        : null;

    return Track(
      id:
          (json['trackId'] as num?)?.toInt() ??
          (json['id'] as num?)?.toInt() ??
          0,
      title:
          (json['trackName'] as String?) ??
          (json['title'] as String?) ??
          'Unknown Track',
      artist:
          (json['artistName'] as String?) ??
          (json['artist'] as String?) ??
          'Unknown Artist',
      album:
          (json['collectionName'] as String?) ??
          (json['album'] as String?) ??
          '',
      artworkUrl:
          (json['artworkUrl100'] as String?) ??
          (json['artworkUrl'] as String?) ??
          '',
      previewUrl: cleanPreview,
      trackTimeMillis: (json['trackTimeMillis'] as num?)?.toInt() ?? 30000,
      isExplicit:
          (json['trackExplicitness'] as String?) == 'explicit' ||
          (json['isExplicit'] as bool?) == true,
      genre:
          (json['primaryGenreName'] as String?) ??
          (json['genre'] as String?) ??
          '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'trackId': id,
      'trackName': title,
      'artistName': artist,
      'collectionName': album,
      'artworkUrl100': artworkUrl,
      'previewUrl': previewUrl,
      'trackTimeMillis': trackTimeMillis,
      'isExplicit': isExplicit,
      'primaryGenreName': genre,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Track && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
