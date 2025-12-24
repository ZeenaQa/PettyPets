import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class DonationsScreen extends StatefulWidget {
  const DonationsScreen({super.key});

  @override
  State<DonationsScreen> createState() => _DonationsScreenState();
}

class _DonationsScreenState extends State<DonationsScreen> {
  final Map<String, bool> _options = {
    'Food': false,
    'Vaccinations': false,
    'Medical treatment': false,
    'small animal shelters': false,
  };
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Donations')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const PageHeader(title: 'Donations'),
            const Text('Select donation types you can provide and we will match them with nearby clinics.', style: TextStyle(color: AppColors.navy)),
            const SizedBox(height: 12),
            const Divider(color: AppColors.navy),
            const SizedBox(height: 8),
            ..._options.keys.map((key) => CheckboxListTile(
                  value: _options[key],
                  onChanged: (v) => setState(() => _options[key] = v ?? false),
                  title: Text(key),
                )),
            const SizedBox(height: 12),
            const Text('Nearest clinic:'),
            const SizedBox(height: 12),
              AppOutlinedButton(label: 'Attach location', icon: Icons.location_on, onPressed: () {}),
               const SizedBox(height: 12),
            AppPrimaryButton(
              label: 'Submit Donation',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
