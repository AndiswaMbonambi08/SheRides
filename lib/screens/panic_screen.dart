import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PanicScreen extends StatefulWidget {
  const PanicScreen({super.key});

  @override
  State<PanicScreen> createState() => _PanicScreenState();
}

class _PanicScreenState extends State<PanicScreen> {
  bool _triggered = false;

  void _triggerSos() {
    setState(() => _triggered = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Emergency alert sent to your contacts and campus security'),
        backgroundColor: AppColors.danger,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blush,
      appBar: AppBar(backgroundColor: AppColors.blush, title: const Text('Safety')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Are you in danger?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.blushDark),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onLongPress: _triggerSos,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: _triggered ? AppColors.success : AppColors.danger,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (_triggered ? AppColors.successBg : AppColors.dangerBg),
                        blurRadius: 0,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(_triggered ? Icons.check : Icons.warning_amber_rounded,
                            color: Colors.white, size: 32),
                        const SizedBox(height: 6),
                        Text(
                          _triggered ? 'Alert sent' : 'Hold for SOS',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Hold for 3 seconds to alert your contacts and share your live location.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.pinkText),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Will be notified instantly',
                        style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                    const SizedBox(height: 10),
                    _contactRow('M', 'Mom', 'Call and SMS'),
                    _contactRow('K', 'Kiki', 'Call and SMS'),
                    _contactRowIcon(Icons.shield_outlined, 'Campus security', 'Auto-dial'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
                child: const Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 16, color: AppColors.pinkAccent),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Live location shares automatically for 30 minutes once triggered.',
                        style: TextStyle(fontSize: 11, color: AppColors.pinkText),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactRow(String initial, String name, String action) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.pinkPill,
            child: Text(initial, style: const TextStyle(fontSize: 11, color: AppColors.blushDark)),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(name, style: const TextStyle(fontSize: 13))),
          Text(action, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
        ],
      ),
    );
  }

  Widget _contactRowIcon(IconData icon, String name, String action) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: const Color(0xFFF0997B),
          child: Icon(icon, size: 14, color: AppColors.coralText),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(name, style: const TextStyle(fontSize: 13))),
        Text(action, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
      ],
    );
  }
}
