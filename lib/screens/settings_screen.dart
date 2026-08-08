import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _tripUpdates = true;
  bool _shareTripByDefault = false;
  bool _locationAlwaysOn = true;
  bool _darkMode = false;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionLabel('Notifications'),
          _switchTile('Push notifications', 'Ride updates, driver arrival, receipts',
              _pushNotifications, (v) => setState(() => _pushNotifications = v)),
          _switchTile('Trip status updates', 'SMS backup if push notifications fail',
              _tripUpdates, (v) => setState(() => _tripUpdates = v)),
          const SizedBox(height: 18),
          _sectionLabel('Privacy and safety'),
          _switchTile('Share trips by default', 'Automatically share live location with your emergency contacts on every trip',
              _shareTripByDefault, (v) => setState(() => _shareTripByDefault = v)),
          _switchTile('Location access', 'Required so drivers can find you and SOS can share your position',
              _locationAlwaysOn, (v) => setState(() => _locationAlwaysOn = v)),
          _simpleTile(Icons.lock_outline, 'Data and privacy policy', 'How your ID and location data is handled'),
          _simpleTile(Icons.description_outlined, 'Terms of service', ''),
          const SizedBox(height: 18),
          _sectionLabel('Preferences'),
          _switchTile('Dark mode', '', _darkMode, (v) => setState(() => _darkMode = v)),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            leading: const Icon(Icons.language_outlined, color: AppColors.pinkAccent),
            title: const Text('Language', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            trailing: DropdownButton<String>(
              value: _language,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'English', child: Text('English')),
                DropdownMenuItem(value: 'isiZulu', child: Text('isiZulu')),
                DropdownMenuItem(value: 'Afrikaans', child: Text('Afrikaans')),
                DropdownMenuItem(value: 'Sesotho', child: Text('Sesotho')),
              ],
              onChanged: (v) => setState(() => _language = v ?? _language),
            ),
          ),
          const SizedBox(height: 18),
          _sectionLabel('Account'),
          _simpleTile(Icons.mail_outline, 'Change email', ''),
          _simpleTile(Icons.phone_outlined, 'Change phone number', ''),
          _simpleTile(Icons.delete_outline, 'Delete account', 'Permanently remove your data'),
          const SizedBox(height: 18),
          const Center(
            child: Text('SheRides v0.1.0 (pilot build)', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted)),
    );
  }

  Widget _switchTile(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      activeColor: AppColors.pinkAccent,
      value: value,
      onChanged: onChanged,
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: subtitle.isEmpty ? null : Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
    );
  }

  Widget _simpleTile(IconData icon, String title, String subtitle) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: Icon(icon, color: AppColors.pinkAccent),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: subtitle.isEmpty ? null : Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
      trailing: const Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
      onTap: () {},
    );
  }
}
