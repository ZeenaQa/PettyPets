import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class PettyPetsHomeScreen extends StatefulWidget {
  const PettyPetsHomeScreen({super.key});

  @override
  State<PettyPetsHomeScreen> createState() => _PettyPetsHomeScreenState();
}

class _PettyPetsHomeScreenState extends State<PettyPetsHomeScreen> {
  String _selectedType = 'All';

  final List<Map<String, String>> _pets = List.generate(8, (i) {
    final types = ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];
    return {
      'name': 'Pet ${i + 1}',
      'type': types[i % types.length],
    };
  });

  final List<String> _types = ['All', 'Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedType == 'All'
        ? _pets
        : _pets.where((p) => p['type'] == _selectedType).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Petty Pets')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const PageHeader(title: 'Petty Pets'),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Adopted',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${_pets.length}',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Rescued',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 6),
                      Text(
                        '34',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Filter
            PetTypeDropdown(
              label: 'Filter by pet',
              value: _selectedType,
              items: _types,
              onChanged: (v) => setState(() => _selectedType = v ?? 'All'),
              prefixIcon: Icons.pets,
            ),

            const SizedBox(height: 12),
            const Text(
              'Recent pets',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 20,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8, // مهم لتفادي الـ overflow
              ),
              itemBuilder: (context, index) {
                final pet = filtered[index];
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.grey.shade200,
                      child: const Icon(
                        Icons.pets,
                        color: AppColors.navy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pet['name']!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      pet['type']!,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}