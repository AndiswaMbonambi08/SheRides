import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _isVerifying = false;

  // Basic South African ID number check: 13 digits and a valid Luhn checksum.
  bool _isValidSaId(String id) {
    if (id.length != 13 || int.tryParse(id) == null) return false;
    int sum = 0;
    for (int i = 0; i < 13; i++) {
      int digit = int.parse(id[i]);
      if (i.isOdd) {
        int doubled = digit * 2;
        sum += doubled > 9 ? doubled - 9 : doubled;
      } else {
        sum += digit;
      }
    }
    return sum % 10 == 0;
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isVerifying = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _isVerifying = false);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blush,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const SizedBox(height: 12),
                const Text(
                  'Verify it\'s you',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blushDark,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Riders and drivers must verify their South African ID '
                  'before joining SheRides. This keeps everyone on the '
                  'platform accountable.',
                  style: TextStyle(fontSize: 13, color: AppColors.pinkText),
                ),
                const SizedBox(height: 28),
                const _FieldLabel('Full name'),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(hintText: 'Andiswa Mbonambi'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Enter your full name' : null,
                ),
                const SizedBox(height: 16),
                const _FieldLabel('South African ID number'),
                TextFormField(
                  controller: _idController,
                  keyboardType: TextInputType.number,
                  maxLength: 13,
                  decoration: const InputDecoration(hintText: '13 digit ID number'),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter your ID number';
                    if (!_isValidSaId(v)) return 'That ID number doesn\'t look valid';
                    return null;
                  },
                ),
                const SizedBox(height: 4),
                const _FieldLabel('Phone number'),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(hintText: '082 123 4567'),
                  validator: (v) =>
                      (v == null || v.trim().length < 10) ? 'Enter a valid phone number' : null,
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: _isVerifying ? null : _submit,
                  child: _isVerifying
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Verify and continue'),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Your ID is used for verification only and is never '
                    'shared with other riders or drivers.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, top: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.pinkText,
        ),
      ),
    );
  }
}
