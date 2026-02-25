import 'package:first_video/core/error/failure.dart';
import 'package:first_video/core/usecases/usecases.dart';
import 'package:first_video/features/auth/domain/entities/user.dart';
import 'package:first_video/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class CurrentUser implements Usecases<User?, NoParams> {
  final AuthRepository authRepository;
  CurrentUser({required this.authRepository});

  @override
  Future<Either<Failure, User?>> call(NoParams params) async {

    return await authRepository.getCurrentUser();
  }
}

 