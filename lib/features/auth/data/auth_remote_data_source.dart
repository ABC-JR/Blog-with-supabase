import 'package:first_video/core/error/serverexception.dart';
import 'package:first_video/core/network/connection_network.dart';
import 'package:first_video/features/auth/data/model/UserModel.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Session? get CurrentUserSession;
  Future<Usermodel> singIn({required String email, required String password});

  Future<Usermodel> singUp({
    required String email,
    required String password,
    required String name,
  });



  Future<Usermodel?> getcurrentuser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseclient;
  

  AuthRemoteDataSourceImpl({required this.supabaseclient});

  @override
  Future<Usermodel> singIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseclient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = response.user ?? response.session?.user;
      if (user == null || user.id == null) {
        throw Serverexception(message: 'Sign in failed: no user returned');
      }

      // Extract user data and add name from metadata
      final userJson = response.user!.toJson();
      userJson['name'] =
          (response.user!.userMetadata?['name'] as String?) ?? 'User';

      return Usermodel.fromJson(userJson);
    } catch (e) {
      throw Serverexception(message: e.toString());
    }
  }

  @override
  Future<Usermodel> singUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await supabaseclient.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );

      final user = response.user ?? response.session?.user;
      if (user == null || user.id == null) {
        throw Serverexception(message: 'Sign up failed: no user returned');
      }

      // Extract user data and add name from metadata
      final userJson = response.user!.toJson();
      userJson['name'] =
          (response.user!.userMetadata?['name'] as String?) ?? name;

      return Usermodel.fromJson(userJson);
    } catch (e) {
      throw Serverexception(message: e.toString());
    }
  }

  @override
  // TODO: implement CurrentUserSession
  Session? get CurrentUserSession => supabaseclient.auth.currentSession;

  @override
  Future<Usermodel?> getcurrentuser() async {
    try {
     
      


      final res = await supabaseclient
          .from('profiles')
          .select()
          .eq('id', CurrentUserSession!.user.id);

      final data = res[0];
      data['id'] = CurrentUserSession!.user.id;

      return Usermodel.fromJson(data);
    } catch (e) {
      throw Serverexception(message: e.toString());
    }
  }
}
