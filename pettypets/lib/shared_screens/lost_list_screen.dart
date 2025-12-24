import 'package:flutter/material.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class LostListScreen extends StatefulWidget {
  const LostListScreen({super.key});

  @override
  State<LostListScreen> createState() => _LostListScreenState();
}

class _LostListScreenState extends State<LostListScreen> {
  String _selectedType = 'All';

  final List<Map<String, String>> _lostItems = List.generate(8, (i) {
    final types = ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];
    return {
      'title': 'Lost pet #${i + 1}',
      'type': types[i % types.length],
      'reported': '${(i % 5) + 1} day(s) ago',
    };
  });

  final List<String> _types = ['All', 'Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedType == 'All'
        ? _lostItems
        : _lostItems.where((i) => i['type'] == _selectedType).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Losts')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: PageHeader(title: 'Losts'),
          ),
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
                              const Text(
                                'Total losts',
                                style: TextStyle(color: AppColors.navy),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${_lostItems.length}',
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
                              const Text(
                                'Needs attention',
                                style: TextStyle(color: AppColors.navy),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                '2',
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
                // Filter dropdown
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
                mainAxisExtent: 160, // ⭐ الحل النهائي
              ),
              itemBuilder: (context, index) {
                final item = filtered[index];
                return InkWell(
                  onTap: () {},
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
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
                                child: const Icon(
                                  Icons.pets,
                                  color: AppColors.navy,
                                ),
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
                          const SizedBox(height: 8),
                          Text(
                            '${item['type']} · ${item['reported']}',
                            style: const TextStyle(color: Colors.black54),
                          ),
                          const Spacer(),
                          const Align(
                            alignment: Alignment.bottomRight,
                            child: Icon(
                              Icons.chevron_right,
                              color: AppColors.navy,
                            ),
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
