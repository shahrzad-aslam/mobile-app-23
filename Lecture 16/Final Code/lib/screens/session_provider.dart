import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'session_state.dart';

class SessionProvider extends Notifier<SessionState> {
  @override
  SessionState build() {
    return SessionState();
  }

  Future<void> loadSavedSession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('auth_token') ?? '';
    String name = prefs.getString('display_name') ?? "";
    String email = prefs.getString("email") ?? '';
    String avatarPath = prefs.getString("avatar") ?? "";
    // perform state mutation (i.e. update the state)
    state = state.copyWith(
      token: token,
      name: name,
      email: email,
      avatarPath: avatarPath, 
      clearError: true
    );
  }

  void updateProfile(String name) {
    state = state.copyWith(
      name: name
    );
  }
}

final sessionProvider = NotifierProvider<SessionProvider, SessionState>(
  SessionProvider.new,
);
