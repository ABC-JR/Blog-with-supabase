import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:first_video/features/auth/presentation/pages/sign_up_pages.dart';
import 'package:first_video/features/auth/presentation/widgets/my_button.dart';
import 'package:first_video/features/auth/presentation/widgets/my_texfield.dart';
import 'package:first_video/features/blog/presentation/pages/blog_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInPages extends StatefulWidget {
  const SignInPages({super.key});

  @override
  State<SignInPages> createState() => _SignInPagesState();
}

class _SignInPagesState extends State<SignInPages> {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  var final_from_key = GlobalKey<FormState>();

  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if(state is AuthError){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message))
              );
            }
            if(state is AuthSuccess){
              
                Navigator.push(context, MaterialPageRoute(builder: (context) => BlogPage()));
                
              
            }
            if(state is AuthLoading){
               CircularProgressIndicator();
            }
          },
          builder: (context, state) {
            return Form(
              key: final_from_key,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign In",
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),

                  MyTexfield(
                    hinttext: "Email",
                    textcontroller: emailcontroller,
                  ),
                  const SizedBox(height: 15),
                  MyTexfield(
                    hinttext: "Password",
                    textcontroller: passwordcontroller,
                    isobcured: true,
                  ),
                  const SizedBox(height: 20),
                  MyButton(
                    text: "Sign in",
                    onTap: () {
                      if (final_from_key.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          SigninEvent(
                            email: emailcontroller.text,
                            password: passwordcontroller.text,
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpPages()),
                      );
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: Theme.of(context).textTheme.bodyMedium,

                        children: [
                          TextSpan(
                            text: "Sign up",
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppPallete.gradient2,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
