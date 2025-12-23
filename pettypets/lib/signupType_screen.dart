import 'package:flutter/material.dart';
import 'package:pettypets/clinic/auth/clinic_signup_screen.dart';
import 'package:pettypets/volunteer/auth/volunteer_signup_screen.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class SignupTypeScreen extends StatelessWidget {
  const SignupTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up as')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SectionHeader(title: 'Choose account type'),
            Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.local_hospital, color: AppColors.navy),
                    title: const Text('Clinic', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Create an account for your clinic to receive cases and donations'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ClinicSignupScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.volunteer_activism, color: AppColors.navy),
                    title: const Text('Volunteer', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Join as a volunteer to help with rescues and adoptions'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VolunteerSignupScreen(),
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
