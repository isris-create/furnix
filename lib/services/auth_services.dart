import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Send OTP to email
  Future<String?> sendOtpToEmail(String email) async {
    try {
      await _supabase.auth.signInWithOtp(email: email.trim());
      return null; // success
    } catch (e) {
      return e.toString();
    }
  }

  /// Verify OTP code and sign in
  Future<String?> verifyEmailOtp({
    required String email,
    required String token,
  }) async {
    try {
      final res = await _supabase.auth.verifyOTP(
        type: OtpType.email,
        email: email.trim(),
        token: token.trim(),
      );

      if (res.session != null) {
        return null; // success
      } else {
        return "Verification failed: No session returned.";
      }
    } catch (e) {
      return e.toString();
    }
  }

  /// Get current user
  User? get currentUser => _supabase.auth.currentUser;

  /// Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  /// Check if user is logged in
  bool get isLoggedIn => currentUser != null;
}
