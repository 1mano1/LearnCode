import 'package:flutter/material.dart';
import 'package:learncode_app/navigation/main_screen.dart';
import 'package:learncode_app/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _handleRegistration() async {
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      // Show error: fields cannot be empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nombre de usuario y contraseña no pueden estar vacíos.')),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final String username = _usernameController.text;
    final List<String> users = prefs.getStringList('user_list') ?? [];

    if (users.contains(username)) {
      // Show error: username already exists
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('El nombre de usuario "$username" ya existe.')),
      );
      return;
    }

    // Save new user
    users.add(username);
    await prefs.setStringList('user_list', users);
    await prefs.setString('user_password_$username', _passwordController.text);
    await prefs.setString('user_email_$username', _emailController.text);
    await prefs.setInt('user_xp_$username', 0); // Initialize XP

    // Log in the new user
    await prefs.setString('current_user', username);

    // Navigate to the main app
    if (mounted) {
       Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 48),
                const Icon(Icons.code, size: 60, color: Colors.white),
                const SizedBox(height: 8),
                const Center(child: Text('LearnCode', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white))),
                const SizedBox(height: 48),
                const Center(child: Text('Crear Cuenta', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white))),
                const SizedBox(height: 32),
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(labelText: 'Nombre de usuario', prefixIcon: Icon(Icons.person_outline)),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Correo electrónico', prefixIcon: Icon(Icons.mail_outline)),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Contraseña', prefixIcon: Icon(Icons.lock_outline), suffixIcon: Icon(Icons.visibility_off_outlined)),
                ),
                const SizedBox(height: 16),
                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Confirmar contraseña', prefixIcon: Icon(Icons.lock_outline), suffixIcon: Icon(Icons.visibility_off_outlined)),
                ),
                const SizedBox(height: 24),
                GradientButton(
                  onPressed: _handleRegistration,
                  text: 'Crear cuenta',
                ),
                const SizedBox(height: 24),
                const Center(child: Text('o')),
                const SizedBox(height: 24),
                _buildSocialButton('Continuar con Google', Icons.g_mobiledata),
                const SizedBox(height: 16),
                _buildSocialButton('Continuar con GitHub', Icons.code),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('¿Ya tienes una cuenta? '),
                    TextButton(
                      onPressed: () {
                        if (Navigator.canPop(context)) Navigator.pop(context);
                      },
                      child: const Text('Inicia sesión', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                 const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(String text, IconData icon) {
    return OutlinedButton.icon(
      icon: Icon(icon, color: Colors.white),
      onPressed: () {},
      label: Text(text, style: const TextStyle(color: Colors.white)),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        side: const BorderSide(color: Colors.grey),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      ),
    );
  }
}
