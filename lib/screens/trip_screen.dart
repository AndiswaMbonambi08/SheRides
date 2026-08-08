import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'panic_screen.dart';
import 'trip_complete_screen.dart';

class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.coral,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Trip in progress',
                      style: TextStyle(fontSize: 15, color: AppColors.coralText, fontWeight: FontWeight.w500)),
                  Row(
                    children: [
                      Icon(Icons.ios_share, size: 14, color: AppColors.coralAccent),
                      SizedBox(width: 4),
                      Text('Shared with Mom', style: TextStyle(fontSize: 12, color: AppColors.coralAccent)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: const Center(
                  child: Icon(Icons.route_outlined, size: 40, color: AppColors.textMuted),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.pinkPill,
                      child: Text('TN', style: TextStyle(fontSize: 12, color: AppColors.blushDark)),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text('Thandi N. · Toyota Etios', style: TextStyle(fontSize: 13)),
                    ),
                    const Text('ETA 8 min', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.dangerBg,
                    side: BorderSide.none,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PanicScreen()),
                    );
                  },
                  icon: const Icon(Icons.warning_amber_rounded, color: AppColors.danger),
                  label: const Text('Emergency SOS', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const TripCompleteScreen()),
                  );
                },
                child: const Text('Simulate arrival'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
