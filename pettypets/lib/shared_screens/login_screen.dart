import 'package:flutter/material.dart';
import 'package:pettypets/shared_screens/signupType_screen.dart';
import 'package:pettypets/volunteer/volunteer_home_screen.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const SectionHeader(title: 'Welcome back'),
              const Divider(color: AppColors.navy),
              const SizedBox(height: 12),
              Column(
                children: [
                  const AppTextField(label: 'Email', prefixIcon: Icons.email),
                  const SizedBox(height: 12),
                  const AppTextField(label: 'Password', obscureText: true, prefixIcon: Icons.lock),
                  const SizedBox(height: 20),
                  AppPrimaryButton(
                    label: 'Log in',
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const VolunteerHomeScreen()),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  AppOutlinedButton(
                    label: 'Create account',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SignupTypeScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
