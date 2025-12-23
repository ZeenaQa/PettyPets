import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class DamageReportScreen extends StatelessWidget {
  const DamageReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Missing Pet')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Missing Pet'),
              const Text('Provide details for a missing pet and attach a location or image if available.', style: TextStyle(color: AppColors.navy)),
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
                    AppPrimaryButton(label: 'Submit', onPressed: () {}),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
