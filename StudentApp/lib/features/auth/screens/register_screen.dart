import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:studentapp/const/app_themes.dart';
import 'package:studentapp/widgets/platform_loading.dart';
import 'package:studentapp/widgets/top_right_toast.dart';
import 'package:studentapp/features/auth/bloc/auth_bloc.dart';
import 'package:studentapp/features/auth/bloc/auth_event.dart';
import 'package:studentapp/features/auth/bloc/auth_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  
  String _selectedProgram = 'CMA_USA';
  bool _obscurePassword = true;

  final List<Map<String, String>> _programs = [
    {'value': 'CMA_USA', 'label': 'CMA USA'},
    {'value': 'ACCA', 'label': 'ACCA'},
    {'value': 'FINANCE_AI', 'label': 'AI for Financial Analysis'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitRegister() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            AuthRegisterRequested(
              name: _nameController.text.trim(),
              email: _emailController.text.trim(),
              phone: _phoneController.text.trim(),
              password: _passwordController.text,
              program: _selectedProgram,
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
          if (state is AuthAuthenticated) {
            TopRightToast.show(
              context,
              title: "Registration Success",
              message: "Your AIMER student account was created successfully.",
              type: ToastType.success,
            );
            Navigator.pop(context); // Return to login screen
          } else if (state is AuthFailure) {
            TopRightToast.show(
              context,
              title: "Registration Failed",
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
                                  Icons.person_add_alt_1_rounded,
                                  color: AppColors.primary,
                                  size: 36,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              "Create Account",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Join AIMER B-School and access courses on the go.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Name Field
                            const Text(
                              "Full Name *",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xE6113255),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _nameController,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              decoration: const InputDecoration(
                                hintText: "Aditi Menon",
                                prefixIcon: Icon(Icons.person_outline_rounded, color: AppColors.textLight, size: 20),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Full name is required";
                                }
                                if (value.trim().length < 2) {
                                  return "Please enter your full name";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),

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

                            // Phone Field
                            const Text(
                              "Phone Number *",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xE6113255),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              decoration: const InputDecoration(
                                hintText: "+919876543210",
                                prefixIcon: Icon(Icons.phone_outlined, color: AppColors.textLight, size: 20),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Phone number is required";
                                }
                                final phoneRegExp = RegExp(r'^\+?[0-9]{8,15}$');
                                if (!phoneRegExp.hasMatch(value.replaceAll(RegExp(r'\s+'), ''))) {
                                  return "Please enter a valid phone number";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),

                            // Program Field (Dropdown)
                            const Text(
                              "Academic Program *",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xE6113255),
                              ),
                            ),
                            const SizedBox(height: 8),
                             DropdownButtonFormField<String>(
                              initialValue: _selectedProgram,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.class_outlined, color: AppColors.textLight, size: 20),
                              ),
                              icon: const Icon(Icons.arrow_drop_down_rounded, color: AppColors.textLight),
                              items: _programs.map((program) {
                                return DropdownMenuItem<String>(
                                  value: program['value'],
                                  child: Text(program['label']!),
                                );
                              }).toList(),
                              onChanged: isLoading
                                  ? null
                                  : (value) {
                                      if (value != null) {
                                        setState(() {
                                          _selectedProgram = value;
                                        });
                                      }
                                    },
                            ),
                            const SizedBox(height: 20),

                            // Password Field
                            const Text(
                              "Password *",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xE6113255),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              enabled: !isLoading,
                              onFieldSubmitted: (_) => isLoading ? null : _submitRegister(),
                              decoration: InputDecoration(
                                hintText: "••••••••",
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
                              onPressed: isLoading ? null : _submitRegister,
                              child: const Text("Register"),
                            ),
                            const SizedBox(height: 24),

                            // Redirect to Login
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Already have an account? ",
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                                ),
                                GestureDetector(
                                  onTap: isLoading
                                      ? null
                                      : () {
                                          Navigator.pop(context);
                                        },
                                  child: const Text(
                                    "Login",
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
                          message: "Creating account...",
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
