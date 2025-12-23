import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class RequestItemScreen extends StatelessWidget {
  const RequestItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adoption Request')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Adoption'),
              const Text(
                'Submit a request to adopt a pet. Provide details and a contact number so we can reach you.',
                style: TextStyle(color: AppColors.navy),
              ),
              const SizedBox(height: 12),
              Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Divider(color: AppColors.navy),
                    const SizedBox(height: 12),
                    AppOutlinedButton(
                      label: 'Attach image',
                      icon: Icons.image,
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Type', prefixIcon: Icons.pets),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Category', prefixIcon: Icons.category),
                    const SizedBox(height: 12),
                    const AppTextField(label: 'Phone number', prefixIcon: Icons.phone),
                    const SizedBox(height: 20),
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
