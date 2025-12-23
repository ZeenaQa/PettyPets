import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ClinicHomeScreen extends StatelessWidget {
  const ClinicHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      drawer: AppDrawer(
        onProfileTap: () {},
        onReportTap: () {},
        onAdoptionTap: () {},
        onOfferAdoptionTap: () {
          
        },
        onDonateTap: () {},
        onLostTap: () {},
        onHelpTap: () {}, onPettyPits: () {  },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(title: 'Clinic Home'),
            const Text('Manage clinic requests, donations, and appointments.', style: TextStyle(color: AppColors.navy)),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  AppActionCard(icon: Icons.receipt_long, label: 'Requests', onTap: () {}),
                  AppActionCard(icon: Icons.local_hospital, label: 'Donations', onTap: () {}),
                  AppActionCard(icon: Icons.medical_services, label: 'Appointments', onTap: () {}),
                  AppActionCard(icon: Icons.people, label: 'Volunteers', onTap: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
