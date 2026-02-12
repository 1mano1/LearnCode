import 'package:flutter/material.dart';
import 'package:learncode_app/utils/app_colors.dart';
import 'package:learncode_app/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LessonCompletedScreen extends StatefulWidget {
  const LessonCompletedScreen({super.key});

  @override
  State<LessonCompletedScreen> createState() => _LessonCompletedScreenState();
}

class _LessonCompletedScreenState extends State<LessonCompletedScreen> {
  bool _isSaving = false;

  Future<void> _handleCollectXp() async {
    setState(() {
      _isSaving = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final String? currentUser = prefs.getString('current_user');

    if (currentUser != null) {
      final int currentXp = prefs.getInt('user_xp_$currentUser') ?? 0;
      final int newXp = currentXp + 80;
      await prefs.setInt('user_xp_$currentUser', newXp);
    }

    // A small delay to give a sense of saving
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      // Pop the screen to go back to home
      Navigator.of(context).pop();
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.pets, size: 150, color: AppColors.orange),
            const SizedBox(height: 32),
            const Text('¡Lección completa!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text.rich(
              TextSpan(
                style: TextStyle(fontSize: 20, color: AppColors.textSlightlyFaded),
                children: [
                  TextSpan(text: 'Has ganado '),
                  TextSpan(
                    text: '80 XP',
                    style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.orange),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: _isSaving
                  ? const CircularProgressIndicator()
                  : GradientButton(
                      onPressed: _handleCollectXp,
                      text: 'Recoger 80 XP',
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
