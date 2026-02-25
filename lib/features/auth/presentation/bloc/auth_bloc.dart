import 'package:first_video/core/common/cubit/cubit/app_cubit_cubit.dart';
import 'package:first_video/core/usecases/usecases.dart';
import 'package:first_video/features/auth/domain/entities/user.dart';
import 'package:first_video/features/auth/domain/usecases/current_user.dart';
import 'package:first_video/features/auth/domain/usecases/usecases_signin.dart';
import 'package:first_video/features/auth/domain/usecases/usecases_signup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  UserSignup  _userSignup ;
  UserSignin _userSignin ;
  CurrentUser _currentUser ;

  AppCubitCubit _appCubitCubit;



  

  AuthBloc(
    {
      required UserSignup userSignup,
      required UserSignin userSignin,
      required CurrentUser currentUser,
      required AppCubitCubit appCubitCubit,

    }

  ) 
  : _userSignup = userSignup  , 
  _userSignin = userSignin,
  _currentUser = currentUser,
  _appCubitCubit = appCubitCubit,

   super(AuthInitial()) {
    on<AuthInitialEvent>((event, emit) async {
      await onSignUp(emit, event);
    });

    on<SigninEvent>((event, emit) async {
      await onSignIn(emit, event);

    });  
    on<GetCurrentUserEvent>((event, emit) async{
    

      emit(AuthLoading());
      final res = await _currentUser(NoParams());
    
      res.fold((l) => 
      emit(AuthError(message: l.toString())),
       (r) {
        print(r?.email);
        _updateuser(emit, r!);
       }
       );
    });

  

  
  }
  

  void _updateuser(Emitter<AuthState> emit, User user){
    _appCubitCubit.updateUser(user);
    emit(AuthSuccess(user: user));
  }

  Future<void> onSignIn(Emitter<AuthState> emit, SigninEvent event) async {
      emit(AuthLoading());
    final res = await _userSignin(
      UsecasesSignin(email: event.email, password: event.password)
    );
    res.fold((l) => emit(AuthError(message: l.toString())), (r) => _updateuser(emit, r));
  }

  Future<void> onSignUp(Emitter<AuthState> emit, AuthInitialEvent event) async {
    emit(AuthLoading());
    
    final res = await _userSignup(UsecasesSignup(
      email: event.email,
      password: event.password,
      name: event.name,
    ));
    
    res.fold((l) => emit(AuthError(message: l.toString())), (r) => _updateuser(emit, r));
  }

}
