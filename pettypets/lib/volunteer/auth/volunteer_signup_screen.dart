import 'package:flutter/material.dart';
import 'package:pettypets/volunteer/volunteer_home_screen.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class VolunteerSignupScreen extends StatelessWidget {
  const VolunteerSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account - Volunteer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SectionHeader(title: 'Volunteer Information'),
            const Divider(color: AppColors.navy),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppTextField(label: 'Name', prefixIcon: Icons.person),
                const SizedBox(height: 12),
                const AppTextField(label: 'Email', prefixIcon: Icons.email),
                const SizedBox(height: 12),
                const AppTextField(label: 'Password', obscureText: true, prefixIcon: Icons.lock),
                const SizedBox(height: 12),
                const AppTextField(label: 'City', prefixIcon: Icons.location_city),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  label: 'Create account',
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const VolunteerHomeScreen(),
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
