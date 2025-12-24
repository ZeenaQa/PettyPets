import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class VolunteerProfileScreen extends StatelessWidget {
  const VolunteerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Volunteer Profile')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PageHeader(title: '    '),
              const SectionHeader(title: 'Volunteer Information'),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Name: ...', style: const TextStyle(fontSize: 16)),
                  SizedBox(height: 8),
                  Text('Points: ...',style: const TextStyle(fontSize: 16)),
                  SizedBox(height: 8),
                  Text('Location: ...',style: const TextStyle(fontSize: 16)),
                  SizedBox(height: 8),
                  Text('Achievements:',style: const TextStyle(fontSize: 16)),
                  SizedBox(height: 6),
                  
                ],
              ),
            
            ],
          ),
        ),
      ),
    );
  }
}
