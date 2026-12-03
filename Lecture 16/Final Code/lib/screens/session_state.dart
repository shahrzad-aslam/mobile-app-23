
class SessionState {
  // State properties, can be null
  final String? token;
  final String? name;
  final String? email;
  final String? avatarPath;
  final String? errorMessage;

  // named parameter constructor
  SessionState({
    this.token, 
    this.name,
    this.email,
    this.avatarPath,
    this.errorMessage,
  });

  // copyWith method to copy the state
  SessionState copyWith({
    String? token,
    String? name,
    String? email,
    String? avatarPath,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SessionState(
      token: token ?? this.token,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarPath: avatarPath ?? this.avatarPath,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
