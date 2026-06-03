import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../onboarding/providers/onboarding_provider.dart';

class OnboardingChoiceScreen extends StatelessWidget {
  const OnboardingChoiceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue[900] ?? Colors.blue,
              Colors.blue[600] ?? Colors.blueAccent,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 80,
                  child: Center(
                    child: Text(
                      'Rezoned',
                      style: Theme.of(context).textTheme.displayMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),
                Column(
                  children: [
                    // Text(
                    //   'Always know where your person is.',
                    //   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    //     color: Colors.white70,
                    //     fontSize: 18,
                    //   ),
                    //   textAlign: TextAlign.center,
                    // ),
                    const SizedBox(height: 80),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<OnboardingProvider>().reset();
                        context.push('/onboarding/create-pair');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.blue[900],
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text(
                        'Create Space',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () {
                        context.read<OnboardingProvider>().reset();
                        context.push('/onboarding/join-pair');
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        side: const BorderSide(color: Colors.white, width: 2),
                      ),
                      icon: const Icon(Icons.link, color: Colors.white),
                      label: const Text(
                        'Join Space',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextButton.icon(
                      onPressed: () {
                        context.push('/onboarding/login');
                      },
                      icon: const Icon(Icons.login, color: Colors.white70),
                      label: const Text(
                        'Login',
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
