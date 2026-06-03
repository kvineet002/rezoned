import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart';
import 'features/onboarding/screens/onboarding_choice_screen.dart';
import 'features/onboarding/screens/create_pair_screen.dart';
import 'features/onboarding/screens/share_code_screen.dart';
import 'features/onboarding/screens/join_pair_screen.dart';
import 'features/onboarding/screens/login_screen.dart';
import 'features/onboarding/providers/onboarding_provider.dart';
import 'features/splash/splash_screen.dart';
import 'features/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
      ],
      child: Consumer2<AuthProvider, ThemeProvider>(
        builder: (context, authProvider, themeProvider, _) {
          final goRouter = GoRouter(
            initialLocation: '/',
            redirect: (context, state) {
              // If user is authenticated, don't go to onboarding
              if (authProvider.isAuthenticated &&
                  (state.matchedLocation.startsWith('/onboarding') ||
                      state.matchedLocation == '/')) {
                return '/home';
              }

              // If not authenticated and going to home, go to onboarding
              if (!authProvider.isAuthenticated &&
                  state.matchedLocation == '/home') {
                return '/';
              }

              return null;
            },
            routes: [
              GoRoute(
                path: '/',
                name: 'splash',
                builder: (context, state) => const SplashScreen(),
              ),
              GoRoute(
                path: '/onboarding',
                name: 'onboarding',
                builder: (context, state) => const OnboardingChoiceScreen(),
              ),
              GoRoute(
                path: '/onboarding/create-pair',
                name: 'create-pair',
                builder: (context, state) => const CreatePairScreen(),
              ),
              GoRoute(
                path: '/onboarding/share-code',
                name: 'share-code',
                builder: (context, state) => const ShareCodeScreen(),
              ),
              GoRoute(
                path: '/onboarding/join-pair',
                name: 'join-pair',
                builder: (context, state) => const JoinPairScreen(),
              ),
              GoRoute(
                path: '/onboarding/login',
                name: 'login',
                builder: (context, state) => const LoginScreen(),
              ),
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          );

          return MaterialApp.router(
            title: 'Rezoned',
            theme: themeProvider.isDarkMode
                ? ThemeData.dark(useMaterial3: true)
                : ThemeData(
                    useMaterial3: true,
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: Colors.blue,
                      brightness: Brightness.light,
                    ),
                  ),
            routerConfig: goRouter,
          );
        },
      ),
    );
  }
}
