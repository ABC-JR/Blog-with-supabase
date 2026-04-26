import 'dart:io';

import 'package:dio/dio.dart';
import 'package:first_video/core/error/failure.dart';
import 'package:first_video/core/network/api.dart';
import 'package:first_video/features/home/models/songmodel.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_repository.g.dart';

@riverpod
HomeRepository homeRepository(HomeRepositoryRef ref) {
  return HomeRepository();
}

class HomeRepository {
  Future<Either<Failure, String>> uploadSong({
    required File selectedAudio,
    required File selectedThumbnail,
    required String songName,
    required String artist,
    required String hexcode,
    required String token,
  }) async {
    try {
      final dio = Dio();

      FormData formData = FormData.fromMap({
        'song': await MultipartFile.fromFile(selectedAudio.path),
        'thumbnail': await MultipartFile.fromFile(selectedThumbnail.path),
        'artist': artist,
        'song_name': songName,
        'hex_code': hexcode,
      });
      final response = await dio.post(
        Api.baseUrl + '/music/upload',
        data: formData,
        options: Options(headers: {'x-auth-token': token}),
      );

      // print(response.data);
      print('Response Status: ${response.statusCode}');
      print('Response Data: ${response.data}');

      final res = await response.data.toString();
      if (response.statusCode != 201) {
        return Right(res);
      }

      return Left(Failure(res));
    } catch (e) {
      print('Upload Error Details: $e');
      return Left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, String>> deleteSong({
    required String songId,
    required String token,
  }) async {
    try {
      final dio = Dio();

      final response = await dio.delete(
        Api.baseUrl + '/music/delete/$songId',
        options: Options(headers: {'x-auth-token': token}),
      );

      // print(response.data);
      final res = await response.data.toString();
      if (response.statusCode != 200) {
        return Right(res);
      }

      return Left(Failure(res));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, List<SongModel>>> getAllSongs({
    required String token,
  }) async {
    try {
      final dio = Dio();

      print("testing $token");
      final responce = await dio.get(
        Api.baseUrl + '/music/list',
        options: Options(headers: {'x-auth-token': token}),
      );

      var resBodyMap = responce.data;

      if (responce.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        return Left(Failure(resBodyMap['detail'].toString()));
      }

      resBodyMap = resBodyMap as List;

      List<SongModel> songlist = [];

      for (final map in resBodyMap) {
        songlist.add(SongModel.fromMap(map));
      }

      return Right(songlist);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, List<SongModel>>> getAllFavSongs({
    required String token,
  }) async {
    try {
      final dio = Dio();

      print("testing $token");
      final responce = await dio.get(
        Api.baseUrl + '/music/list/favorites',
        options: Options(headers: {'x-auth-token': token}),
      );

      var resBodyMap = responce.data;

      if (responce.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        return Left(Failure(resBodyMap['detail'].toString()));
      }

      resBodyMap = resBodyMap as List;

      List<SongModel> songlist = [];

      for (final map in resBodyMap) {
        songlist.add(SongModel.fromMap(map['song']));
      }

      return Right(songlist);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, bool>> favSongs({
    required String token,
    required String songId,
  }) async {
    try {
      final dio = Dio();

      print("testing $token");
      final responce = await dio.post(
        Api.baseUrl + '/music/favorite',
        options: Options(headers: {'x-auth-token': token}),
        data: {'song_id': songId},
      );

      var resBodyMap = responce.data;

      if (responce.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        return Left(Failure(resBodyMap['detail'].toString()));
      }

      return Right(resBodyMap['message']);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
