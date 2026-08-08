import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'trip_screen.dart';

class DriverMatchScreen extends StatelessWidget {
  const DriverMatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blush,
      appBar: AppBar(backgroundColor: AppColors.blush),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Driver found',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.blushDark),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.pinkPill,
                          child: Text('TN', style: TextStyle(color: AppColors.blushDark, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Thandi N.', style: TextStyle(fontWeight: FontWeight.w600)),
                              Row(
                                children: [
                                  Icon(Icons.verified_user, size: 13, color: AppColors.success),
                                  SizedBox(width: 4),
                                  Text('ID verified driver · 4.9', style: TextStyle(fontSize: 12, color: AppColors.pinkText)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Text('4 min away', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Vehicle', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                          Text('Toyota Etios · CA 12 FS GP', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.message_outlined, size: 18),
                      label: const Text('Message'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.ios_share, size: 18),
                      label: const Text('Share trip'),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const TripScreen()),
                  );
                },
                child: const Text('Start trip'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
