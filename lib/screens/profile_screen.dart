import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'settings_screen.dart';
import 'faq_screen.dart';
import 'emergency_contacts_screen.dart';

class ProfileScreen extends StatelessWidget {
  final bool embedded;
  const ProfileScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    final content = SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: const [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.pinkPill,
                child: Text('AM', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.blushDark)),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Andiswa Mbonambi', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                    SizedBox(height: 2),
                    Text('andiswa@example.com', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppColors.successBg, borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: const [
                Icon(Icons.verified_user, size: 16, color: AppColors.success),
                SizedBox(width: 8),
                Text('ID verified', style: TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _sectionLabel('Account'),
          _profileTile(context, Icons.person_outline, 'Personal details', 'Name, phone, ID verification'),
          _profileTile(context, Icons.local_taxi_outlined, 'Trip history', 'View all past trips'),
          _profileTile(context, Icons.payment_outlined, 'Payment methods', 'Cash, card, wallet'),
          const SizedBox(height: 18),
          _sectionLabel('Safety'),
          _profileTile(
            context,
            Icons.contact_phone_outlined,
            'Emergency contacts',
            'Manage who gets alerted on SOS',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const EmergencyContactsScreen()),
            ),
          ),
          _profileTile(context, Icons.shield_outlined, 'Safety centre', 'Safety tips and resources'),
          const SizedBox(height: 18),
          _sectionLabel('Support'),
          _profileTile(
            context,
            Icons.help_outline,
            'FAQ',
            'Common questions answered',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const FaqScreen()),
            ),
          ),
          _profileTile(
            context,
            Icons.settings_outlined,
            'Settings',
            'Notifications, privacy, language',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text('Log out', style: TextStyle(color: AppColors.danger)),
            ),
          ),
        ],
      ),
    );

    if (embedded) return content;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: content,
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted),
      ),
    );
  }

  Widget _profileTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle, {
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap ?? () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Icon(icon, size: 20, color: AppColors.pinkAccent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
