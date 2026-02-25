import 'package:first_video/core/common/cubit/cubit/app_cubit_cubit.dart';
import 'package:first_video/core/network/connection_network.dart';
import 'package:first_video/core/secret/app_secret.dart';
import 'package:first_video/features/auth/data/auth_remote_data_source.dart';
import 'package:first_video/features/auth/data/repositories/auth_repositoryimp.dart';
import 'package:first_video/features/auth/domain/repository/auth_repository.dart';
import 'package:first_video/features/auth/domain/usecases/current_user.dart';
import 'package:first_video/features/auth/domain/usecases/usecases_signin.dart';
import 'package:first_video/features/auth/domain/usecases/usecases_signup.dart';
import 'package:first_video/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:first_video/features/blog/data/data/datasources/blog_local_datasource.dart';
import 'package:first_video/features/blog/data/data/datasources/blog_remote_source.dart';
import 'package:first_video/features/blog/domain/repository/blog_repository.dart';
import 'package:first_video/features/blog/domain/repository/blog_repository_impl.dart';
import 'package:first_video/features/blog/domain/usecases/_all_.dart';
import 'package:first_video/features/blog/domain/usecases/upload_blog.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

// network helpers
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:path_provider/path_provider.dart';




final servicelocator = GetIt.instance;




Future<void> initAuthModule() async {
  final supbase = await Supabase.initialize(
    url: AppSecret.supabaseUrl,
    anonKey: AppSecret.supabaseAnnonKey,
  );
  // register connectivity utilities before any feature modules
  servicelocator.registerLazySingleton<InternetConnection>(() => InternetConnection());
  servicelocator.registerLazySingleton<ConnectionNetwork>(
      () => ConnectedNetwworkImp(internetConnection: servicelocator()));

  _initauth();
  _initBlog();

  servicelocator.registerLazySingleton(() => supbase.client);

  servicelocator.registerLazySingleton(() => AppCubitCubit());

  final dir = await getApplicationDocumentsDirectory();
  // Hive no longer exposes a `defaultDirectory` setter. initialize with
  // `Hive.init` (or `Hive.initFlutter()` when using hive_flutter).
  Hive.init(dir.path);

  // open boxes used throughout the app so that `Hive.box` calls later
  // (registered as lazy singletons) will succeed immediately.
  await Hive.openBox('blogs');
}


void _initauth() {
  servicelocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      supabaseclient: servicelocator(),
    
    ),
  );

  servicelocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(authRemoteDataSource: servicelocator() ,   internetConnection: servicelocator(),),
  );

  servicelocator.registerFactory(() => UserSignup(servicelocator()));
  servicelocator.registerFactory(() => UserSignin(servicelocator()));

  servicelocator.registerFactory(
    () => CurrentUser(authRepository: servicelocator()),
  );

  servicelocator.registerLazySingleton(
    () => AuthBloc(
      userSignup: servicelocator(),
      userSignin: servicelocator(),
      currentUser: servicelocator(),
      appCubitCubit: servicelocator(),
    ),
  );
}

void _initBlog() {
  servicelocator.registerFactory<BlogRemoteSource>(
    () => BlogRemoteSourceImpl(supabasclient: servicelocator()),
  );

  servicelocator.registerFactory<BlogRepository>(
    () => BlogRepositoryImpl(blogRemoteSource: servicelocator() , 
    blogLocalDatasourcesImp: servicelocator() , 
    connectedNetwworkImp: servicelocator()
    ),
  );

  servicelocator.registerFactory(() => UploadBlog(servicelocator()));



  servicelocator.registerFactory<BlogLocalDatasource>(
    ()=> BlogLocalDatasourcesImp(box: servicelocator())
  );


  servicelocator.registerFactory(
    () => GetAllBlogs(blogRepository: servicelocator()),
  );

    servicelocator.registerLazySingleton(
    () => Hive.box('blogs'),
  );

  servicelocator.registerLazySingleton(
    () => BlogBloc(uploadBlog: servicelocator(), getAllBlogs: servicelocator()),
  );
}
