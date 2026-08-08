import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final List<String> _reasons = [
    'Driver behaviour felt unsafe',
    'Route deviated unexpectedly',
    'Vehicle didn\'t match details',
    'Something else',
  ];
  String? _selected;
  final _detailsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blush,
      appBar: AppBar(backgroundColor: AppColors.blush, title: const Text('Report an incident')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('What happened?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.blushDark)),
              const SizedBox(height: 12),
              ..._reasons.map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () => setState(() => _selected = r),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _selected == r ? AppColors.pinkAccent : Colors.transparent,
                            width: 1.5,
                          ),
                        ),
                        child: Text(r, style: const TextStyle(fontSize: 13)),
                      ),
                    ),
                  )),
              const SizedBox(height: 8),
              TextField(
                controller: _detailsController,
                maxLines: 4,
                decoration: const InputDecoration(hintText: 'Add any details that might help (optional)'),
              ),
              const SizedBox(height: 10),
              const Text(
                'This report goes to SheRides safety review and stays attached to the driver\'s record.',
                style: TextStyle(fontSize: 11, color: AppColors.pinkText),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _selected == null
                    ? null
                    : () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Report submitted to safety review')),
                        );
                        Navigator.of(context).pop();
                      },
                child: const Text('Submit report'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
