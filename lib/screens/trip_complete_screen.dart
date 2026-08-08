import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'report_screen.dart';

class TripCompleteScreen extends StatefulWidget {
  const TripCompleteScreen({super.key});

  @override
  State<TripCompleteScreen> createState() => _TripCompleteScreenState();
}

class _TripCompleteScreenState extends State<TripCompleteScreen> {
  int _rating = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.coral,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(color: AppColors.successBg, shape: BoxShape.circle),
                child: const Icon(Icons.check, color: AppColors.success, size: 28),
              ),
              const SizedBox(height: 14),
              const Text('You\'ve arrived safely',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.coralText)),
              const SizedBox(height: 4),
              const Text('Res building, CUT campus · 12 min trip',
                  style: TextStyle(fontSize: 12, color: AppColors.pinkText)),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.pinkPill,
                          child: Text('TN', style: TextStyle(fontSize: 11, color: AppColors.blushDark)),
                        ),
                        SizedBox(width: 10),
                        Text('Thandi N.', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: List.generate(5, (i) {
                        return IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () => setState(() => _rating = i + 1),
                          icon: Icon(
                            i < _rating ? Icons.star : Icons.star_border,
                            color: AppColors.coralAccent,
                            size: 26,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Rate and finish'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ReportScreen()),
                  );
                },
                icon: const Icon(Icons.flag_outlined, size: 16),
                label: const Text('Report a concern'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
