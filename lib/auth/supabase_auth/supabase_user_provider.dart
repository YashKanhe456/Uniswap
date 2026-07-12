import 'package:supabase_flutter/supabase_flutter.dart';

import '/backend/supabase/supabase.dart';
import '../base_auth_user_provider.dart';

export '../base_auth_user_provider.dart';

class SupabaseAuthUser extends BaseAuthUser {
  SupabaseAuthUser(this.user);
  User? user;

  @override
  bool get loggedIn => user != null;

  @override
  AuthUserInfo get authUserInfo => AuthUserInfo(
        uid: user?.id,
        email: user?.email,
        displayName: user?.userMetadata?['display_name'] as String?,
        photoUrl: user?.userMetadata?['photo_url'] as String?,
        phoneNumber: user?.phone,
      );

  @override
  Future? delete() => null;

  @override
  Future? updateEmail(String email) =>
      SupaFlow.client.auth.updateUser(UserAttributes(email: email));

  @override
  Future? updatePassword(String newPassword) =>
      SupaFlow.client.auth.updateUser(UserAttributes(password: newPassword));

  @override
  Future? sendEmailVerification() {
    final email = user?.email;
    if (email == null) {
      return null;
    }
    return SupaFlow.client.auth.resend(type: OtpType.signup, email: email);
  }

  @override
  bool get emailVerified => user?.emailConfirmedAt != null;

  @override
  Future refreshUser() async {
    if (SupaFlow.client.auth.currentSession != null) {
      await SupaFlow.client.auth.refreshSession();
    }
    user = SupaFlow.client.auth.currentUser;
  }

  static BaseAuthUser fromSupabaseUser(User? user) => SupabaseAuthUser(user);
}

Stream<BaseAuthUser> supabaseAuthUserStream() =>
    SupaFlow.client.auth.onAuthStateChange.map<BaseAuthUser>((data) {
      currentUser = SupabaseAuthUser(data.session?.user);
      return currentUser!;
    });
