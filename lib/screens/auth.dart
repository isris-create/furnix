import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:funix/components/button.dart';
import 'package:funix/components/textinput.dart';
import 'package:funix/cubit/auth_cubit.dart';
import 'package:funix/cubit/authstate.dart';
import 'package:funix/screens/otp_screen.dart';

class AuthScreen extends StatelessWidget {
  // email controller
  final TextEditingController email = TextEditingController();

  AuthScreen({super.key});
  @override
  Widget build(BuildContext context) {
    // bloc consumer
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        } else if (state is OtpSent) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => OtpScreen(email: state.email)),
          );
        }
      },
      builder: (context, state) {
        final loading = state is AuthLoading;
        return Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // logo
                    Image.asset('lib/images/vv.png', height: 150)
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: Offset(1, 1),
                          curve: Curves.easeOutBack,
                        )
                        .then()
                        .shake(hz: 3, offset: const Offset(0, 6)),

                    const SizedBox(height: 10),
                    // welcome message
                    const Text(
                      'Please Signin to continue',
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),

                    const SizedBox(height: 40),
                    //email input
                    TextInput(
                      hintText: 'Email',
                      controller: email,
                      icon: Icons.email,
                    ),

                    const SizedBox(height: 30),
                    // continue button
                    Button(
                      onpressed: loading
                          ? null
                          : () {
                              final enteredEmail = email.text.trim();
                              if (enteredEmail.isNotEmpty) {
                                context.read<AuthCubit>().sendOtp(enteredEmail);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Email is required'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                      child: loading ? 'Sending...' : 'Continue',
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
