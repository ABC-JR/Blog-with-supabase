import 'package:first_video/features/home/models/songmodel.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_local_repository.g.dart';

@riverpod
HomeLocalRepository homeLocalRepository(HomeLocalRepositoryRef ref) {
  return HomeLocalRepository();
}

class HomeLocalRepository {
  final Box box = Hive.box('songsBox');

  void uploadLocalSong(SongModel songmodel) {
    box.put(songmodel.id, songmodel.toJson());
  }

  List<SongModel> loadSongs() {
    List<SongModel> songs = [];

    for (final key in box.keys) {
      final data = box.get(key);

      if (data != null) {
        songs.add(SongModel.fromJson(data));
      }
    }

    return songs;
  }
}