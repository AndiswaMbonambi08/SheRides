import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() => _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final List<Map<String, String>> _contacts = [
    {'name': 'Mom', 'phone': '082 555 0111', 'relation': 'Family'},
    {'name': 'Kiki', 'phone': '071 555 0222', 'relation': 'Friend'},
    {'name': 'Campus security', 'phone': '051 507 4417', 'relation': 'Institution'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency contacts')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'These people will be called and messaged, and shown your live '
            'location, if you trigger SOS during a trip.',
            style: TextStyle(fontSize: 12, color: AppColors.pinkText),
          ),
          const SizedBox(height: 16),
          ..._contacts.map((c) => _contactTile(c)),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add emergency contact'),
          ),
        ],
      ),
    );
  }

  Widget _contactTile(Map<String, String> c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.pinkPill,
            child: Text(c['name']![0], style: const TextStyle(fontSize: 13, color: AppColors.blushDark)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c['name']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Text('${c['relation']} · ${c['phone']}', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, size: 18, color: AppColors.textMuted),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
