// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SongModel {
  final String  id;
  final String song_name;
  final String artist;
  final String hex_code;
  final String thumbnails_url;
  final String song_url;

  SongModel({
    required this.id,
    required this.song_name,
    required this.artist,
    required this.hex_code,
    required this.thumbnails_url,
    required this.song_url
  });


  factory SongModel.fromMap(Map<String, dynamic> map) {
    return SongModel(
      id: map['id'] as String,
      song_name: map['song_name'] as String,
      artist: map['artist'] as String,
      hex_code: map['hex_code'] as String,
      thumbnails_url: map['thumbnail_url'] as String,
      song_url: map['song_url'] as String,
    );
  }

  




  SongModel copyWith({
    String? id,
    String? song_name,
    String? artist,
    String? hex_code,
    String? thumbnails_url,
    String? song_url,
  }) {
    return SongModel(
      id: id ?? this.id,
      song_name: song_name ?? this.song_name,
      artist: artist ?? this.artist,
      hex_code: hex_code ?? this.hex_code,
      thumbnails_url: thumbnails_url ?? this.thumbnails_url,
      song_url: song_url ?? this.song_url,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'song_name': song_name,
      'artist': artist,
      'hex_code': hex_code,
      'thumbnail_url': thumbnails_url,
      'song_url': song_url,
    };
  }

  String toJson() => json.encode(toMap());

  factory SongModel.fromJson(String source) => SongModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SongModel(id: $id, song_name: $song_name, artist: $artist, hex_code: $hex_code, thumbnails_url: $thumbnails_url, song_url: $song_url)';
  }

  @override
  bool operator ==(covariant SongModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.song_name == song_name &&
      other.artist == artist &&
      other.hex_code == hex_code &&
      other.thumbnails_url == thumbnails_url &&
      other.song_url == song_url;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      song_name.hashCode ^
      artist.hashCode ^
      hex_code.hashCode ^
      thumbnails_url.hashCode ^
      song_url.hashCode;
  }
}
