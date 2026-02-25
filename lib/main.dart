import 'package:first_video/core/common/cubit/cubit/app_cubit_cubit.dart';
import 'package:first_video/core/secret/app_secret.dart';
import 'package:first_video/core/theme/theme.dart';
import 'package:first_video/features/auth/initdepository.dart';
import 'package:first_video/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:first_video/features/auth/presentation/pages/sign_in_pages.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:first_video/features/blog/presentation/pages/blog_page.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final supbase = await Supabase.initialize(
    url: AppSecret.supabaseUrl,
    anonKey: AppSecret.supabaseAnnonKey,
  );

  await initAuthModule();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => servicelocator<AuthBloc>()),
        BlocProvider(create: (context) => servicelocator<AppCubitCubit>()),
        BlocProvider(create: (context) => servicelocator<BlogBloc>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  void initState() {
    context.read<AuthBloc>().add(GetCurrentUserEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Baglan project',
      theme: AppTheme.darkthemode,
      home: BlocSelector<AppCubitCubit,AppCubitState ,  bool>(
        selector: (state) {
            return  state is AppLoggedInState;

        },
        builder: (context, state) {
          if(state is AppLoggedInState){
            return BlogPage();
            
            
          }
          return SignInPages();
        },
      ),
    );
  }
}
