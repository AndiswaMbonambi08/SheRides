import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const List<Map<String, String>> _faqs = [
    {
      'q': 'Why do I need to submit my ID number?',
      'a': 'Every rider and driver on SheRides is verified using their South '
          'African ID number before they can use the app. This confirms real '
          'identities and helps keep the community accountable. Your ID is '
          'used only for verification and is never shown to other users.',
    },
    {
      'q': 'How does the SOS button work?',
      'a': 'Hold the SOS button for 3 seconds during a trip to send an instant '
          'alert. Your chosen emergency contacts are called and messaged, your '
          'live location is shared automatically for 30 minutes, and if you have '
          'campus security added as a contact, they are alerted too.',
    },
    {
      'q': 'Are drivers background checked?',
      'a': 'Yes. Drivers go through ID verification and a background check '
          'before they can accept rides. If a driver receives a serious safety '
          'report, their account is reviewed and may be suspended while the '
          'report is investigated.',
    },
    {
      'q': 'Who can see my live location?',
      'a': 'By default, only your matched driver can see your location during '
          'an active trip, so they can find you. If you turn on trip sharing or '
          'trigger SOS, your chosen emergency contacts can see your live '
          'location too, for the duration of that trip or alert.',
    },
    {
      'q': 'What happens after I submit an incident report?',
      'a': 'Your report goes to the SheRides safety review process and stays '
          'attached to the driver or rider\'s record. Serious reports are '
          'reviewed promptly and may result in account suspension while an '
          'investigation is carried out.',
    },
    {
      'q': 'Can I use SheRides without sharing my trip with anyone?',
      'a': 'Yes, trip sharing is optional per ride unless you\'ve turned on '
          '"share trips by default" in settings. The SOS button and location '
          'sharing to your driver are the only safety features that stay on, '
          'since they\'re core to how the app keeps you safe.',
    },
    {
      'q': 'Is my data sold or shared with advertisers?',
      'a': 'No. SheRides does not sell personal data or share it with '
          'advertisers. Data collected is used only to operate the app safely, '
          'in line with South Africa\'s POPIA data protection requirements. Full '
          'details are in the privacy policy under Settings.',
    },
    {
      'q': 'What areas does SheRides currently operate in?',
      'a': 'SheRides is currently in closed pilot testing with a small group of '
          'trusted riders and drivers in Durban. Wider availability will follow '
          'once the pilot has proven safe and reliable.',
    },
    {
      'q': 'How do I add or change an emergency contact?',
      'a': 'Go to Profile, then Emergency contacts, to add, remove, or update '
          'the people who are alerted if you trigger SOS.',
    },
    {
      'q': 'I\'m having a problem with the app. Who do I contact?',
      'a': 'Reach out through the Support option in Settings, or email the '
          'SheRides pilot team directly. Since this is a pilot, response times '
          'may vary, but every report is read.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FAQ')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = _faqs[index];
          return Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: Container(
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 14),
                childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                iconColor: AppColors.pinkAccent,
                collapsedIconColor: AppColors.textMuted,
                title: Text(item['q']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(item['a']!, style: const TextStyle(fontSize: 12, color: AppColors.textMuted, height: 1.5)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
