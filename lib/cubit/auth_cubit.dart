import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funix/cubit/authstate.dart';
import 'package:funix/services/auth_services.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService authService;

  AuthCubit(this.authService) : super(AuthInitial());

  /// Send OTP to Email
  Future<void> sendOtp(String email) async {
    emit(AuthLoading());
    final error = await authService.sendOtpToEmail(email);
    if (error == null) {
      emit(OtpSent(email));
    } else {
      emit(AuthError(error));
    }
  }

  /// Verify the OTP
  Future<void> verifyOtp(String email, String token) async {
    emit(AuthLoading());
    final error = await authService.verifyEmailOtp(email: email, token: token);
    if (error == null) {
      emit(AuthSuccess());
    } else {
      emit(AuthError(error));
    }
  }

  /// Sign out
  Future<void> signOut() async {
    emit(AuthLoading());
    await authService.signOut();
    emit(SignedOut());
  }
}
