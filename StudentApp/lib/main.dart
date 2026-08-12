import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:studentapp/features/auth/data/auth_repository.dart';
import 'package:studentapp/features/auth/bloc/auth_bloc.dart';
import 'package:studentapp/features/auth/bloc/auth_event.dart';
import 'package:studentapp/features/auth/bloc/auth_state.dart';
import 'package:studentapp/features/auth/screens/login_screen.dart';
import 'package:studentapp/features/home/screens/home_screen.dart';
import 'package:studentapp/widgets/platform_loading.dart';
import 'const/app_themes.dart';

void main() {
  // Ensure native bindings are initialized for SharedPreferences persistence
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(
          create: (context) => AuthRepository(preferSimulated: false),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
            )..add(AuthCheckRequested()), // Dispatch token check on launch
          ),
        ],
        child: MaterialApp(
          title: 'AIMER Student App',
          theme: AppThemes.lightTheme,
          debugShowCheckedModeBanner: false,
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthAuthenticated) {
                return const HomeScreen();
              } else if (state is AuthUnauthenticated) {
                return const LoginScreen();
              } else if (state is AuthInitial) {
                // Splash loading screen on app launch
                return const Scaffold(
                  body: PlatformLoadingWidget(
                    message: "Initializing AIMER Student App...",
                  ),
                );
              } else {
                // Default back to LoginScreen for any unexpected/error states
                return const LoginScreen();
              }
            },
          ),
        ),
      ),
    );
  }
}
