

import 'dart:io';

import 'package:first_video/core/provider/current_user_notifier.dart';
import 'package:first_video/core/utils/to_hex.dart';
import 'package:first_video/features/home/models/songmodel.dart';
import 'package:first_video/features/home/repository/home_local_repository.dart';
import 'package:first_video/features/home/repository/home_repository.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'homeviewmodel.g.dart';





@riverpod 
Future<List<SongModel>> getAllSongs(GetAllSongsRef ref) async {
  // AuthLocalRepository _authLocalRepository = ref.read(authLocalRepositoryProvider);


  // final token = await _authLocalRepository.getToken();
  // print('testing1: $token');
  final user = ref.watch(currentUserNotifierProvider);
  if (user == null || user.token.isEmpty) {
    throw Exception('Пожалуйста, сначала залогиньтесь');
  }
  
  final token = user.token;

  final res = await ref.watch(homeRepositoryProvider).getAllSongs(token: token);

  return switch(res){
    Left(value:final l)=> throw l.message ,
    Right(value:final r)=> r ,
  };
}



@riverpod 
Future<List<SongModel>> getAllFavSongs(GetAllSongsRef ref) async {
  // AuthLocalRepository _authLocalRepository = ref.read(authLocalRepositoryProvider);


  // final token = await _authLocalRepository.getToken();
  // print('testing1: $token');
  final user = ref.watch(currentUserNotifierProvider);
  if (user == null || user.token.isEmpty) {
    throw Exception('Пожалуйста, сначала залогиньтесь');
  }
  
  final token = user.token;

  final res = await ref.watch(homeRepositoryProvider).getAllFavSongs(token: token);

  return switch(res){
    Left(value:final l)=> throw l.message ,
    Right(value:final r)=> r ,
  };
}


@riverpod
class Homeviewmodel  extends _$Homeviewmodel{


  late HomeRepository _homeRepository;


  HomeLocalRepository get _homeLocalRepository => ref.read(homeLocalRepositoryProvider);



  @override
  AsyncValue? build(){
    _homeRepository = ref.watch(homeRepositoryProvider);
    // _homeLocalRepository = ref.watch(homeLocalRepositoryProvider);
    return null;
  }


  Future<void> uploadSong({
    required File selectedAudio, 
    required File selectedThumbnail,
    required String songName , 
    required String artist , 
    required Color selectedColor 
  })async {
    state = AsyncValue.loading();



    final user = ref.read(currentUserNotifierProvider);



    if (user == null || user.token.isEmpty) {
      state = AsyncValue.error(
        'Пожалуйста, сначала залогиньтесь',
        StackTrace.current,
      );
      return;
    }

    final token = user.token;

    final res =  await _homeRepository.uploadSong(
      selectedAudio: selectedAudio, 
      selectedThumbnail: selectedThumbnail, 
      songName: songName, 
      artist: artist, 
      hexcode: rgbToHex(selectedColor), 
      token: token

    );


    final val = switch(res){
      Left(value: final l) => state  = AsyncValue.error(l.message , StackTrace.current),
      Right(value: final r) => state = AsyncValue.data(r)
    };


    print(val);


  }
 
 
  List<SongModel> getRecentlyPlayedSongs() {
    return _homeLocalRepository.loadSongs();
  }




  
  Future<void> favSong({
    required String songId
  })async {
    state = AsyncValue.loading();



    final user = ref.read(currentUserNotifierProvider);



    if (user == null || user.token.isEmpty) {
      state = AsyncValue.error(
        'Пожалуйста, сначала залогиньтесь',
        StackTrace.current,
      );
      return;
    }

    final token = user.token;

    final res =  await _homeRepository.favSongs(
      songId: songId,
      token: token
    );

    


    final val = switch(res){
      Left(value: final l) => state  = AsyncValue.error(l.message , StackTrace.current),
      Right(value: final r) => state = AsyncValue.data(r)
    };


    print(val);


  }
 



}