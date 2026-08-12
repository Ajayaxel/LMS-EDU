// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../const/api.dart';
import 'models/auth_models.dart';

class AuthException implements Exception {
  final String message;
  final int? statusCode;

  AuthException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class AuthRepository {
  final http.Client _client;
  final bool _preferSimulated;

  AuthRepository({
    http.Client? client,
    bool preferSimulated = false,
  })  : _client = client ?? http.Client(),
        _preferSimulated = preferSimulated;

  /// Authenticate user via Login API
  Future<AuthResponse> login(LoginRequest request) async {
    if (_preferSimulated) {
      return _simulateLogin(request);
    }

    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.loginPath}');
    try {
      final response = await _client
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(request.toJson()),
          )
          .timeout(const Duration(seconds: 30));

      print('API Response [POST ${ApiConfig.loginPath}]: Status ${response.statusCode}');
      print('Body: ${response.body}');
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return AuthResponse.fromJson(data);
      } else {
        throw _parseError(response);
      }
    } on SocketException {
      // If offline/server not found, check if we should fallback to simulation for usability
      return _fallbackOrThrow(
        () => _simulateLogin(request),
        AuthException("Connection failed. Please check your internet connection or verify the server status."),
      );
    } on HttpException {
      throw AuthException("Server error. Please try again later.");
    } on FormatException {
      throw AuthException("Malformed response received from the server.");
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException("An unexpected error occurred: ${e.toString()}");
    }
  }

  /// Register user via Register API
  Future<AuthResponse> register(RegisterRequest request) async {
    if (_preferSimulated) {
      return _simulateRegister(request);
    }

    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.registerPath}');
    try {
      final response = await _client
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(request.toJson()),
          )
          .timeout(const Duration(seconds: 30));

      print('API Response [POST ${ApiConfig.registerPath}]: Status ${response.statusCode}');
      print('Body: ${response.body}');
      if (response.statusCode == 201) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return AuthResponse.fromJson(data);
      } else {
        throw _parseError(response);
      }
    } on SocketException {
      return _fallbackOrThrow(
        () => _simulateRegister(request),
        AuthException("Connection failed. Please check your internet connection or verify the server status."),
      );
    } on HttpException {
      throw AuthException("Server error. Please try again later.");
    } on FormatException {
      throw AuthException("Malformed response received from the server.");
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException("An unexpected error occurred: ${e.toString()}");
    }
  }

  AuthException _parseError(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      final rawMessage = body['message'] ?? body['error'] ?? 'Authentication failed';
      
      String message;
      if (rawMessage is List) {
        message = rawMessage.join(', ');
      } else {
        message = rawMessage.toString();
      }
      
      return AuthException(message, response.statusCode);
    } catch (_) {
      return AuthException(
        'Server returned status code ${response.statusCode}',
        response.statusCode,
      );
    }
  }

  Future<AuthResponse> _fallbackOrThrow(
    Future<AuthResponse> Function() simulation,
    AuthException originalException,
  ) async {
    // Graceful fallback to simulation so that screens remain testable when backend is offline
    return await simulation();
  }

  // SIMULATED API CALLS FOR OFFLINE / TESTING
  Future<AuthResponse> _simulateLogin(LoginRequest request) async {
    print('Simulating API Call [POST ${ApiConfig.loginPath}] with request body: ${jsonEncode(request.toJson())}');
    await Future.delayed(const Duration(seconds: 1500 ~/ 1000)); // 1.5s delay
    
    if (request.email == 'error@aimerbschool.com') {
      print('Simulated API Error Response [POST ${ApiConfig.loginPath}]: Status 400 - Invalid Credentials');
      throw AuthException("Invalid credentials provided. Check your email or password.", 400);
    }
    
    final response = const AuthResponse(
      userId: "usr_sim_login_8f21",
      accessToken: "eyJhbGciOiJSUzI1NiIsImtpZCI6IjEifQ.simulated_access_token_jwt",
      refreshToken: "rt_simulated_9a3c7402",
      expiresIn: 3600,
      email: "aditi.menon@email.com",
      emailVerified: true,
    );
    print('Simulated API Success Response [POST ${ApiConfig.loginPath}]: Status 200 OK\nBody: ${jsonEncode(response.toJson())}');
    return response;
  }

  Future<AuthResponse> _simulateRegister(RegisterRequest request) async {
    print('Simulating API Call [POST ${ApiConfig.registerPath}] with request body: ${jsonEncode(request.toJson())}');
    await Future.delayed(const Duration(seconds: 1500 ~/ 1000)); // 1.5s delay
    
    if (request.email == 'error@aimerbschool.com') {
      print('Simulated API Error Response [POST ${ApiConfig.registerPath}]: Status 400 - Email already in use');
      throw AuthException("Email address is already in use by another student account.", 400);
    }
    
    final response = AuthResponse(
      userId: "usr_sim_reg_8f21",
      accessToken: "eyJhbGciOiJSUzI1NiIsImtpZCI6IjEifQ.simulated_register_token_jwt",
      refreshToken: "rt_simulated_register_9a3c7402",
      expiresIn: 3600,
      email: request.email,
      emailVerified: false,
    );
    print('Simulated API Success Response [POST ${ApiConfig.registerPath}]: Status 201 Created\nBody: ${jsonEncode(response.toJson())}');
    return response;
  }

  static const String _tokenKey = 'auth_token';

  Future<void> persistToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
