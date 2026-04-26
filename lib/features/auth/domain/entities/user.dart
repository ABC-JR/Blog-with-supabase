// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:first_video/features/home/models/fav_song_model.dart';

class User {
  String password;
  String email;
  String name;
  String token;
  List<FavSongModel>? listfavmodel ; 

  User({required this.password,required this.email , required this.name  , required this.token  , this.listfavmodel });

 
}
