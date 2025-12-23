import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class SafetyReportScreen extends StatelessWidget {
  const SafetyReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help Request')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Report'),
              const Text('Report safety concerns regarding animals or locations.', style: TextStyle(color: AppColors.navy)),
              const SizedBox(height: 12),
              Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Divider(color: AppColors.navy),
                    const SizedBox(height: 12),
                    AppOutlinedButton(label: 'Attach image', icon: Icons.image, onPressed: () {}),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Phone number', prefixIcon: Icons.phone),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Description', maxLines: 4, prefixIcon: Icons.notes),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Type', prefixIcon: Icons.pets),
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
