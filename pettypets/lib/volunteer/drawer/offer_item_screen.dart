import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class OfferItemScreen extends StatelessWidget {
  const OfferItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adoption Offer')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Adoption Offer'),
              const Text(
                'Share details about a pet you want to offer for adoption. Add images and contact info for interested adopters.',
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
                    AppPrimaryButton(label: 'Post Offer', onPressed: () {}),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
