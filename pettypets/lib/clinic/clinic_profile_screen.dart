import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ClinicProfileScreen extends StatelessWidget {
  const ClinicProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clinic Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            SectionHeader(title: 'Clinic Information'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name: ...'),
                SizedBox(height: 8),
                Text('Location: ...'),
                SizedBox(height: 8),
                Text('✔ Accepts donations'),
                SizedBox(height: 4),
                Text('✔ Free treatment for points members'),
                SizedBox(height: 8),
                Text('Help category: Cats / Dogs'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
