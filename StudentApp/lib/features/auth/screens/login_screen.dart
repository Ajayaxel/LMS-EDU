// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:studentapp/const/app_themes.dart';
import 'package:studentapp/widgets/platform_loading.dart';
import 'package:studentapp/widgets/top_right_toast.dart';
import 'package:studentapp/features/auth/bloc/auth_bloc.dart';
import 'package:studentapp/features/auth/bloc/auth_event.dart';
import 'package:studentapp/features/auth/bloc/auth_state.dart';
import 'package:studentapp/features/auth/screens/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            AuthLoginRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isDesktop = mediaQuery.size.width > 700;

    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          print('LoginScreen BlocConsumer Listener: state is $state');
          if (state is AuthAuthenticated) {
            TopRightToast.show(
              context,
              title: "Welcome Back!",
              message: "Successfully signed in to AIMER Student.",
              type: ToastType.success,
            );
          } else if (state is AuthFailure) {
            print('LoginScreen Listener: calling TopRightToast.show with error: ${state.errorMessage}');
            TopRightToast.show(
              context,
              title: "Login Failed",
              message: state.errorMessage,
              type: ToastType.error,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Stack(
            children: [
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                    child: Container(
                      width: isDesktop ? 500 : double.infinity,
                      decoration: isDesktop
                          ? BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x07000000),
                                  blurRadius: 20,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            )
                          : null,
                      padding: isDesktop ? const EdgeInsets.all(40) : EdgeInsets.zero,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // AIMER Header Logo
                            Center(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.infoBg,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.infoBorder),
                                ),
                                child: const Icon(
                                  Icons.school_rounded,
                                  color: AppColors.primary,
                                  size: 36,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              "Welcome to AIMER",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Enter your email and password to access your student account.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Email Field
                            const Text(
                              "Email *",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xE6113255),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              decoration: const InputDecoration(
                                hintText: "aditi.menon@email.com",
                                prefixIcon: Icon(Icons.mail_outline_rounded, color: AppColors.textLight, size: 20),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Email is required";
                                }
                                final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                                if (!emailRegExp.hasMatch(value.trim())) {
                                  return "Please enter a valid email address";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),

                            // Password Field
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Password *",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xE6113255),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: isLoading
                                      ? null
                                      : () {
                                          TopRightToast.show(
                                            context,
                                            title: "Password Reset",
                                            message: "Password reset link sent to your registered email.",
                                            type: ToastType.info,
                                          );
                                        },
                                  child: const Text(
                                    "Forgot?",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              enabled: !isLoading,
                              onFieldSubmitted: (_) => isLoading ? null : _submitLogin(),
                              decoration: InputDecoration(
                                hintText: "Enter password",
                                prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textLight, size: 20),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  child: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.textLight,
                                    size: 20,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Password is required";
                                }
                                if (value.length < 6) {
                                  return "Password must be at least 6 characters long";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 28),

                            // Submit Button
                            ElevatedButton(
                              onPressed: isLoading ? null : _submitLogin,
                              child: const Text("Login"),
                            ),
                            const SizedBox(height: 24),

                            // Simulation Info banner
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.warningBg,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.warningBorder),
                              ),
                              child: const Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.lightbulb_outline_rounded, color: AppColors.warningIcon, size: 18),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      "Simulation Mode: Use 'error@aimerbschool.com' as email to test API failure simulation.",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.warningText,
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Redirect to Register
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "New to AIMER? ",
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                                ),
                                GestureDetector(
                                  onTap: isLoading
                                      ? null
                                      : () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const RegisterScreen(),
                                            ),
                                          );
                                        },
                                  child: const Text(
                                    "Create Account",
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Reactive blocking loading mask
              if (isLoading)
                Positioned.fill(
                  child: Container(
                    color: const Color(0x33113255), // Brand-aligned transparent background mask
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x14000000),
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: const PlatformLoadingWidget(
                          size: 32.0,
                          message: "Logging in...",
                          isCentered: false,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
