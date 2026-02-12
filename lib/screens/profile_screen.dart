import 'package:flutter/material.dart';
import 'package:learncode_app/screens/certificate_screen.dart';
import 'package:learncode_app/screens/login_screen.dart';
import 'package:learncode_app/utils/app_colors.dart';
import 'package:learncode_app/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // LOGOUT METHOD
  Future<void> _handleLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user');

    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.darkNavy,
        appBar: AppBar(
          toolbarHeight: 120,
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: Container(
             decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.headerGradientLeft, AppColors.headerGradientRight],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _buildProfileHeader(),
              ),
            ),
          ),
          bottom: const TabBar(
            tabs: [Tab(text: 'Resumen'), Tab(text: 'Certificados')],
            indicatorColor: Colors.white,
            indicatorWeight: 3,
          ),
        ),
        body: TabBarView(
          children: [
            _SummaryView(onLogout: () => _handleLogout(context)), // Pass handler
            const _CertificatesView(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(40)),
          child: const Icon(Icons.pets, color: Colors.white, size: 48),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('CodeXolo', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 4),
              const Text('Miembro desde Enero 2024', style: TextStyle(fontSize: 14, color: Colors.white70)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primaryPurple, borderRadius: BorderRadius.circular(12)),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.emoji_events, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text('Nivel 5', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(25)),
          child: const Icon(Icons.school, color: Colors.white),
        ),
      ],
    );
  }
}

// "Resumen" Tab
class _SummaryView extends StatelessWidget {
  final VoidCallback onLogout;
  const _SummaryView({required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          children: [
            Expanded(child: _buildStatCard(icon: Icons.book, value: '22', label: 'Lecciones completadas')),
            const SizedBox(width: 16),
            Expanded(child: _buildStatCard(icon: Icons.star, value: '3,450', label: 'XP total')),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildStatCard(icon: Icons.local_fire_department, value: '12 días', label: 'Racha actual')),
            const SizedBox(width: 16),
            Expanded(child: _buildStatCard(icon: Icons.crisis_alert, value: '74', label: 'Ejercicios resueltos')),
          ],
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            const Icon(Icons.workspace_premium, color: AppColors.orange),
            const SizedBox(width: 8),
            const Text('Insignias desbloqueadas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            _buildBadge('🌟', gradient: const LinearGradient(colors: [AppColors.headerGradientLeft, AppColors.headerGradientRight]), isUnlocked: true),
            _buildBadge('🔥', color: AppColors.badgeRedOrange, isUnlocked: true),
            _buildBadge('🏆', color: AppColors.badgePinkPurple, isUnlocked: true),
            _buildBadge('🔄', color: AppColors.darkBlue, isUnlocked: false),
            _buildBadge('⭐', color: AppColors.badgeYellowOrange, isUnlocked: true),
            _buildBadge('✨', color: AppColors.darkBlue, isUnlocked: false),
            _buildBadge('💎', color: AppColors.darkBlue, isUnlocked: false),
            _buildBadge('🏅', color: AppColors.darkBlue, isUnlocked: false),
          ],
        ),
        const SizedBox(height: 48),
        ElevatedButton(
          onPressed: onLogout,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.red.withOpacity(0.8),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: const Text('Cerrar Sesión', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ],
    );
  }
}

// "Certificados" Tab
class _CertificatesView extends StatelessWidget {
  const _CertificatesView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildCourseCard(context, icon: Icons.code, title: 'Fundamentos de Python', date: '20 de Febrero de 2024', color: AppColors.cyan),
        const SizedBox(height: 12),
        _buildCourseCard(context, icon: Icons.code_off, title: 'Fundamentos de C++', date: '15 de Enero de 2024', color: AppColors.pink),
      ],
    );
  }
}

// --- HELPER WIDGETS ---

Widget _buildStatCard({required IconData icon, required String value, required String label}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.darkBlue, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: (icon == Icons.book ? AppColors.green : (icon == Icons.star || icon == Icons.local_fire_department) ? AppColors.orange : AppColors.cyan).withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: icon == Icons.book ? AppColors.green : (icon == Icons.star || icon == Icons.local_fire_department) ? AppColors.orange : AppColors.cyan),
          ),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
        ],
      ),
    );
}

Widget _buildBadge(String emoji, {Color? color, Gradient? gradient, required bool isUnlocked}) {
    return Container(
      decoration: BoxDecoration(
        gradient: isUnlocked ? gradient : null,
        color: isUnlocked && gradient == null ? color : (isUnlocked ? null : AppColors.darkBlue),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          emoji,
          style: TextStyle(fontSize: 32, color: isUnlocked ? Colors.white : Colors.white24),
        ),
      ),
    );
}

Widget _buildCourseCard(BuildContext context, {required IconData icon, required String title, required String date, required Color color}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: AppColors.darkBlue, borderRadius: BorderRadius.circular(16)),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 14, color: Colors.white54),
                      const SizedBox(width: 4),
                      Text(date, style: const TextStyle(fontSize: 12, color: Colors.white54)),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.check_circle, color: AppColors.green),
          ],
        ),
        const SizedBox(height: 16),
        GradientButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CertificateScreen(courseTitle: title)),
            );
          },
          text: 'Descargar certificado',
        ),
      ],
    ),
  );
}
