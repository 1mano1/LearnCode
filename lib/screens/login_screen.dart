import 'package:flutter/material.dart';
import 'package:learncode_app/navigation/main_screen.dart';
import 'package:learncode_app/screens/register_screen.dart';
import 'package:learncode_app/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _handleLogin() async {
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, ingresa tu usuario y contraseña.')),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final String username = _usernameController.text;
    
    // Retrieve the stored password for the given username
    final String? storedPassword = prefs.getString('user_password_$username');

    if (storedPassword == null || storedPassword != _passwordController.text) {
      // Show error: user not found or password incorrect
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario o contraseña incorrectos.')),
      );
      return;
    }

    // Log in the user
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.code, size: 60, color: Colors.white),
              const SizedBox(height: 8),
              const Center(child: Text('LearnCode', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white))),
              const SizedBox(height: 48),
              const Center(child: Text('Iniciar Sesión', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white))),
              const SizedBox(height: 32),
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'Nombre de usuario', prefixIcon: Icon(Icons.person_outline)),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Contraseña', prefixIcon: Icon(Icons.lock_outline), suffixIcon: Icon(Icons.visibility_off_outlined)),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: () {}, child: const Text('¿Olvidaste tu contraseña?')),
              ),
              const SizedBox(height: 24),
              GradientButton(
                onPressed: _handleLogin,
                text: 'Iniciar sesión',
              ),
              const SizedBox(height: 32),
              _buildSocialButton('Continuar con Google', Icons.g_mobiledata),
              const SizedBox(height: 16),
              _buildSocialButton('Continuar con GitHub', Icons.code),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('¿No tienes una cuenta? '),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const RegisterScreen()),
                      );
                    },
                    child: const Text('Regístrate', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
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
