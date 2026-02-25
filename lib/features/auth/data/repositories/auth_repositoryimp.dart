

import 'package:first_video/core/error/failure.dart';
import 'package:first_video/core/error/serverexception.dart';
import 'package:first_video/core/network/connection_network.dart';
import 'package:first_video/features/auth/data/auth_remote_data_source.dart';
import 'package:first_video/features/auth/domain/entities/user.dart';
import 'package:first_video/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource ;
    final ConnectionNetwork internetConnection;
  AuthRepositoryImpl({ required this.internetConnection ,required this.authRemoteDataSource}) ;

  @override
  Future<Either<Failure, User>> signInWithEmailAndPassword({required String email, required String password}) async{
    try{  
      final result =  await authRemoteDataSource.singIn(email: email, password: password) ;
      return Right(result) ;
    }catch(e){
      return Left(Failure(e.toString())) ;
      
    } 
  }

  @override
  Future<Either<Failure, User>> signUpWithEmailAndPasswordAndName({required String email, required String password, required String name}) async{
    
    try{
      final result = await  authRemoteDataSource.singUp(email: email, password: password, name: name);
      return Right(result) ;



    }
    catch(e){
      return Left(Failure(e.toString())) ;
    }
  }
  
@override
Future<Either<Failure, User?>> getCurrentUser() async {
  try {

    if (await internetConnection.isConnected) {
      final result = await authRemoteDataSource.getcurrentuser();

      if (result == null) {
        return Left(Failure('User not logged in'));
      }

      return Right(result);
    }

    final result = await authRemoteDataSource.getcurrentuser();

    if (result == null) {
      return Left(Failure('User not logged in'));
    }

    return Right(result); // ← ВОТ ЭТОГО НЕ ХВАТАЛО

  } catch (e) {
    return Left(Failure(e.toString()));
  }
}
}