import 'package:flutter/material.dart';
import 'package:pettypets/clinic/clinic_home_screen.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ClinicSignupScreen extends StatelessWidget {
  const ClinicSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account - Clinic')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SectionHeader(title: 'Clinic Information'),
            const Divider(color: AppColors.navy),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppTextField(label: 'Clinic name', prefixIcon: Icons.local_hospital),
                const SizedBox(height: 12),
                const AppTextField(label: 'Email', prefixIcon: Icons.email),
                const SizedBox(height: 12),
                const AppTextField(label: 'Password', obscureText: true, prefixIcon: Icons.lock),
                const SizedBox(height: 12),
                const AppTextField(label: 'Clinic location', prefixIcon: Icons.location_on),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  label: 'Create account',
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClinicHomeScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
