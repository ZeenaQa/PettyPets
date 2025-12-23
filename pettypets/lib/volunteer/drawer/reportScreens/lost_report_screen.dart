import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class LostReportScreen extends StatelessWidget {
  const LostReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lost Report')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Lost Report'),
              const Text('Report a lost pet with details and contact info so volunteers can help locate it.', style: TextStyle(color: AppColors.navy)),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
