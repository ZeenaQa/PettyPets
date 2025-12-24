import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ClinicProfileScreen extends StatefulWidget {
  const ClinicProfileScreen({super.key});

  @override
  State<ClinicProfileScreen> createState() => _ClinicProfileScreenState();
}

class _ClinicProfileScreenState extends State<ClinicProfileScreen> {
  late final Map<String, bool> _options = {
    'Accepts donations': false,
    'Free treatment for points members': false,
  };

  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      appBar: AppBar(title: const Text('Clinic Profile')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PageHeader(title: 'Clinic'),
              const SectionHeader(title: 'Clinic Information'),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Name: ...', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('Location: ...', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  
            ..._options.keys.map((key) => CheckboxListTile(
  value: _options[key],
  onChanged: (v) => setState(() => _options[key] = v ?? false),
  title: Text(
    key,
    style: const TextStyle(color: AppColors.navy),
  ),
  contentPadding: EdgeInsets.zero, 
)),

                  const SizedBox(height: 8),
                  const Text('Help category: Cats / Dogs', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('Branches: ...', style: TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 18),
              const SectionHeader(title: 'Services & Hours'),
              const AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Services: Vaccination, Treatment, Surgery'),
                    SizedBox(height: 8),
                    Text('Opening hours: 09:00 - 17:00'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const SectionHeader(title: 'Contact'),
              const AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email: ...'),
                    SizedBox(height: 8),
                    Text('Phone: ...'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              AppPrimaryButton(label: 'Edit Profile', onPressed: () {}),
              const SizedBox(height: 12),
              AppOutlinedButton(label: 'Request Support', icon: Icons.volunteer_activism, onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
