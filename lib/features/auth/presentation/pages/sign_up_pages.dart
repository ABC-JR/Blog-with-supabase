import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:first_video/features/auth/presentation/widgets/my_button.dart';
import 'package:first_video/features/auth/presentation/widgets/my_texfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPages extends StatefulWidget {
  const SignUpPages({super.key});

  @override
  State<SignUpPages> createState() => _SignUpPagesState();
}

class _SignUpPagesState extends State<SignUpPages> {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final namecontroller = TextEditingController();

  var final_from_key = GlobalKey<FormState>();

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    namecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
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
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Welcome ${state.user.name}"))
              );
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
                    "SignUp.",
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),

                  MyTexfield(hinttext: "Name", textcontroller: namecontroller),
                  const SizedBox(height: 15),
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
                    onTap: () {
                      if (final_from_key.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          AuthInitialEvent(
                            email: emailcontroller.text,
                            password: passwordcontroller.text,
                            name: namecontroller.text,
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: Theme.of(context).textTheme.bodyMedium,

                        children: [
                          TextSpan(
                            text: "Sign in",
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
