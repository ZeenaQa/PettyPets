import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class HelpCasesScreen extends StatefulWidget {
  const HelpCasesScreen({super.key});

  @override
  State<HelpCasesScreen> createState() => _HelpCasesScreenState();
}

class _HelpCasesScreenState extends State<HelpCasesScreen> {
  String _selectedType = 'All';

  final List<Map<String, String>> _cases = List.generate(8, (i) {
    final types = ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];
    return {
      'title': 'Help case #${i + 1}',
      'type': types[i % types.length],
      'meta': 'Pickup / Recovery / Adoption · ${(i % 3) + 1} day(s) ago',
    };
  });

  final List<String> _types = ['All', 'Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedType == 'All'
        ? _cases
        : _cases.where((c) => c['type'] == _selectedType).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Help Cases')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: PageHeader(title: 'Help Cases'),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Open assistance cases that require volunteer attention.',
              style: TextStyle(color: AppColors.navy),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Total cases', style: TextStyle(color: AppColors.navy)),
                              const SizedBox(height: 8),
                              Text(
                                '${_cases.length}',
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Urgent', style: TextStyle(color: AppColors.navy)),
                              const SizedBox(height: 8),
                              const Text(
                                '1',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: PetTypeDropdown(
                        label: 'Filter by pet',
                        value: _selectedType,
                        items: _types,
                        onChanged: (v) => setState(() => _selectedType = v ?? 'All'),
                        prefixIcon: Icons.pets,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 170,

              ),
              itemBuilder: (context, index) {
                final item = filtered[index];
                return InkWell(
                  onTap: () {},
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.grey.shade200,
                                child: const Icon(Icons.pets, color: AppColors.navy),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item['title']!,
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${item['type']} · ${item['meta']}',
                            style: const TextStyle(color: Colors.black54),
                          ),
                          const Spacer(),
                          const Align(
                            alignment: Alignment.bottomRight,
                            child: Icon(Icons.chevron_right, color: AppColors.navy),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
