import 'package:app/config/app_router.dart';
import 'package:app/core/utils/deep_link.dart';
import 'package:app/core/utils/image_manager.dart';
import 'package:app/core/utils/media_query.dart';
import 'package:app/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/hex_colors..dart';
import '../cubit/auth_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _showPassword = true;

  @override
  @override
  void initState() {
    super.initState();
    deepLinks(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthCubitState>(
      listener: (context, state) {
        if (state is EmailSignInSuccess) {
          Navigator.pushReplacementNamed(context, Routes.layoutScreen);
        }else if (state is GoogleSignInSuccess) {
          Navigator.pushReplacementNamed(context, Routes.layoutScreen);
        }else if (state is FacebookSignInSuccess) {
          Navigator.pushReplacementNamed(context, Routes.layoutScreen);
        }else if (state is EmailSignInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
        else if (state is GoogleSignInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
        else if (state is FacebookSignInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
            body: SingleChildScrollView(
              child: Stack(
                children: [
                  SizedBox(
                    width: context.width,
                    height: context.height,
                    child: Image.asset(
                      ImageManager.loginWallpaper,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 80,
                    left: 20,
                    right: 20,
                    top: 200,
                    child:Container(
                      height: 400,
                      width: 400,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [
                            //Colors.white.withOpacity(.4),
                            Colors.grey.withOpacity(.5),
                            Colors.teal.shade900.withOpacity(.7),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 18.0,right: 18,),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Login",
                                style: TextStyle(
                                  fontFamily: AppString.fontFamily,
                                  fontSize: 54,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                height: 26,
                              ),
                              TextFormField(
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  hintText: 'Email',
                                  prefixIcon:
                                  Icon(Icons.email, color: Colors.grey.shade800),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(22),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              TextFormField(
                                controller: passwordController,
                                keyboardType: TextInputType.text,
                                obscureText: _showPassword,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  hintText: 'Password',
                                  prefixIcon:
                                  Icon(Icons.lock, color: Colors.grey.shade800),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _showPassword
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: Colors.grey.withAlpha(900),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _showPassword = !_showPassword;
                                      });
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(22),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 60,
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  final email = emailController.text.trim();
                                  final password = passwordController.text.trim();

                                  if (email.isEmpty || password.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text(
                                            'Please enter all fields (email and password)'),
                                        )
                                    );
                                    return;
                                  }
                                  // Validate email format
                                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text('Please enter a valid email'),
                                      ),
                                    );
                                    return;
                                  }
                                  context.read<AuthCubit>().emailSignUp(email: email, pass: password);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  minimumSize: const Size(double.infinity, 50),
                                ),
                                child: Text(
                                  'LOGIN',
                                  style: TextStyle(
                                    fontFamily: AppString.fontFamily,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 26,
                                    color: Colors.teal.shade800,
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: (){
                                      context.read<AuthCubit>().signInWithFacebook();
                                    },
                                    icon: const Icon(
                                      Icons.facebook,
                                      color: Colors.blue,
                                      size: 37,
                                    ),),
                                  const SizedBox(width: 20,),
                                  IconButton(
                                      onPressed: (){
                                        context.read<AuthCubit>().googleSignIn();
                                      },
                                      icon: Image.asset(
                                        height: 40,
                                        width: 40,
                                        ImageManager.googleIcon,)
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ));
      },
    );
  }
}
