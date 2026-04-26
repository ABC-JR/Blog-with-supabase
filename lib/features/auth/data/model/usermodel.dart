import 'package:first_video/features/auth/domain/entities/user.dart';
import 'package:first_video/features/home/models/fav_song_model.dart';

class Usermodel extends User{
  Usermodel({required super.password, required super.email, required super.name  , required super.token , super.listfavmodel}) ;



  factory Usermodel.fromJson(Map<String , dynamic> json){
    return Usermodel(
   
      email: json['email'] ?? ' ' ,
      password: json['password'] ?? ' ' ,
      name: json['name'] ?? ' ' , 
      token : json['token'] ?? '' ,
      listfavmodel: json['favorites'] != null 
        ? List<FavSongModel>.from((json['favorites'] as List).map((x) => FavSongModel.fromMap(x)))
        : [],
    );
  }
  Map<String, dynamic> toJson(){
    return <String , dynamic>{
      'email' : email ,
      'password' : password ,
      'name' : name ,
      'token' : token ,
      'favorites': listfavmodel?.map((x) => x.toMap()).toList() ?? [],
    }  ; 
  }


  @override
  String toString() {
    return 'Usermodel{password: $password, email: $email, name: $name, token: $token}';
  }



   Usermodel copyWith({
    String? password,
    String? email,
    String? name,
    String? token  , 
    List<FavSongModel>? listfavmodel,
  }) {
    return Usermodel(
      password: password ?? this.password,
      email: email ?? this.email,
      name: name ?? this.name,
      token: token ?? this.token,
      listfavmodel: listfavmodel ?? this.listfavmodel,

    );
  }


  
}