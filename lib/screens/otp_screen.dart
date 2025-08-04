import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funix/components/textinput.dart';
import 'package:funix/components/button.dart';
import 'package:funix/cubit/auth_cubit.dart';
import 'package:funix/cubit/authstate.dart';

class OtpScreen extends StatelessWidget {
  final String email;
  final TextEditingController codeController = TextEditingController();

  OtpScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushReplacementNamed(context, '/Nav');
        } else if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final loading = state is AuthLoading;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Text("Enter OTP"),
            centerTitle: true,
            leading: Container(),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("OTP sent to $email"),
                const SizedBox(height: 24),
                TextInput(
                  hintText: 'Enter 6-digit code',
                  controller: codeController,
                  icon: Icons.lock,
                ),
                const SizedBox(height: 24),
                Button(
                  onpressed: loading
                      ? null
                      : () {
                          final code = codeController.text.trim();
                          context.read<AuthCubit>().verifyOtp(email, code);
                        },
                  child: loading ? 'Verifying...' : 'Verify',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
