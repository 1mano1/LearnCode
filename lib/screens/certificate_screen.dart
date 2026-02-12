import 'package:flutter/material.dart';
import 'package:learncode_app/utils/app_colors.dart';
import 'package:learncode_app/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CertificateScreen extends StatefulWidget {
  final String courseTitle;

  const CertificateScreen({super.key, required this.courseTitle});

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> {
  String _username = 'Usuario';

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  Future<void> _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('current_user') ?? 'Usuario';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppBar(
        title: const Text('Certificado'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.cyan, width: 2),
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    AppColors.darkBlue.withOpacity(0.8),
                    AppColors.darkNavy.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.school, size: 60, color: AppColors.cyan),
                  const SizedBox(height: 16),
                  const Text(
                    'CERTIFICADO DE FINALIZACIÓN',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Otorgado a:',
                    style: TextStyle(fontSize: 16, color: AppColors.textFaded),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _username, // Use dynamic username
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Por haber completado exitosamente el curso de',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: AppColors.textFaded),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.courseTitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.cyan,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Emitido el 12 de Febrero de 2026', // Hardcoded date
                    style: TextStyle(fontSize: 14, color: AppColors.textFaded),
                  ),
                ],
              ),
            ),
            GradientButton(
              onPressed: () {
                Navigator.pop(context);
              },
              text: 'Aceptar',
            )
          ],
        ),
      ),
    );
  }
}
