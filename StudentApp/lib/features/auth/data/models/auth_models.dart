import 'package:equatable/equatable.dart';

class LoginRequest extends Equatable {
  final String email;
  final String password;

  const LoginRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }

  @override
  List<Object?> get props => [email, password];
}

class RegisterRequest extends Equatable {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String program;

  const RegisterRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.program,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'program': program,
    };
  }

  @override
  List<Object?> get props => [name, email, phone, password, program];
}

class AuthResponse extends Equatable {
  final String userId;
  final String accessToken;
  final String refreshToken;
  final int? expiresIn;
  final String? email;
  final bool? emailVerified;

  const AuthResponse({
    required this.userId,
    required this.accessToken,
    required this.refreshToken,
    this.expiresIn,
    this.email,
    this.emailVerified,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    // Handle nested 'user' block in login response format
    final userMap = json['user'] as Map<String, dynamic>?;
    
    final userId = userMap != null 
        ? userMap['id'] as String? ?? '' 
        : (json['userId'] as String? ?? json['id'] as String? ?? '');
        
    final email = userMap != null 
        ? userMap['email'] as String? 
        : (json['email'] as String?);

    return AuthResponse(
      userId: userId,
      accessToken: json['accessToken'] as String? ?? '',
      refreshToken: json['refreshToken'] as String? ?? '',
      expiresIn: json['expiresIn'] as int?,
      email: email,
      emailVerified: json['emailVerified'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      if (expiresIn != null) 'expiresIn': expiresIn,
      if (email != null) 'email': email,
      if (emailVerified != null) 'emailVerified': emailVerified,
    };
  }

  @override
  List<Object?> get props => [
        userId,
        accessToken,
        refreshToken,
        expiresIn,
        email,
        emailVerified,
      ];
}
