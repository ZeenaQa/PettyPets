import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ComplaintScreen extends StatelessWidget {
  const ComplaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complaint')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Submit Complaint'),
              const Text('Send a complaint about a service or behavior. Provide specifics and attach evidence when possible.', style: TextStyle(color: AppColors.navy)),
              const SizedBox(height: 12),
              Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Divider(color: AppColors.navy),
                    const SizedBox(height: 12),
                    AppOutlinedButton(label: 'Attach image', icon: Icons.image, onPressed: () {}),
                    const SizedBox(height: 8),
                    AppOutlinedButton(label: 'Attach location', icon: Icons.location_on, onPressed: () {}),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Description', maxLines: 4, prefixIcon: Icons.notes),
                    const SizedBox(height: 16),
                    AppPrimaryButton(label: 'Submit Complaint', onPressed: () {}),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
