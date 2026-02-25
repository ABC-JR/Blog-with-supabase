part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}



class AuthInitialEvent extends AuthEvent 
{
  final String email;
  final String password;
  final String name;

  AuthInitialEvent({
    required this.email,
    required this.password,
    required this.name,
  });

  
}

class SigninEvent extends AuthEvent{
  final String email;
  final String password;

  SigninEvent({
    required this.email,
    required this.password,
  });
  
}


class GetCurrentUserEvent extends AuthEvent {
  
}