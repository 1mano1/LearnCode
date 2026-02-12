import 'package:flutter/material.dart';
import 'package:learncode_app/screens/lesson_completed_screen.dart';
import 'package:learncode_app/utils/app_colors.dart';
import 'package:learncode_app/utils/app_theme.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final PageController _pageController = PageController();
  double _progress = 0.5;
  int? _selectedOption;
  int? _incorrectlySelectedOption; // To keep track of the wrong answer
  final int _correctAnswerIndex = 0; // 'A'

  void _onOptionSelected(int? index) {
    setState(() {
      _selectedOption = index;
      // If a wrong answer was previously selected, clear it when a new option is chosen
      if (_incorrectlySelectedOption != null) {
        _incorrectlySelectedOption = null;
      }
    });
  }

  void _checkAnswer() {
    if (_selectedOption == _correctAnswerIndex) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LessonCompletedScreen()),
      );
    } else {
      // Set the state to show the inline error
      setState(() {
        _incorrectlySelectedOption = _selectedOption;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _pageController,
        onPageChanged: (int page) {
          setState(() {
            _progress = (page + 1) / 2;
          });
        },
        children: [
          const _LessonExplanationPage(),
          _LessonQuizPage(
            selectedOption: _selectedOption,
            incorrectOption: _incorrectlySelectedOption,
            onOptionSelected: _onOptionSelected,
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text('Condicionales', style: TextStyle(color: AppColors.textFaded)),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(8.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: _progress,
            minHeight: 8,
            backgroundColor: AppColors.card,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gradientBlue),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: GradientButton(
        onPressed: () {
          if (_pageController.page == 0) {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeIn,
            );
          } else {
            _checkAnswer();
          }
        },
        text: _progress < 1.0 ? 'Continuar' : 'Finalizar',
      ),
    );
  }
}

// ... _LessonExplanationPage, _InfoCard, _CodeBlock remain the same ...
class _LessonExplanationPage extends StatelessWidget {
  const _LessonExplanationPage();
  @override
  Widget build(BuildContext context) {
    const String code = "if (edad >= 18) {\n  console.log(\"Eres mayor de edad\");\n} else {\n  console.log(\"Eres menor de edad\");\n}";
    return const Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           SizedBox(height: 24),
          _InfoCard(),
          SizedBox(height: 24),
          _CodeBlock(code: code),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard();
  @override
  Widget build(BuildContext context) {
        return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
      child: const Row(
        children: [
          Icon(Icons.lightbulb_outline, color: AppColors.orange, size: 32),
          SizedBox(width: 16),
          Expanded(child: Text('Las estructuras If/Else nos permiten tomar decisiones en el código. Usamos if para ejecutar código cuando una condición es verdadera.', style: TextStyle(fontSize: 16, height: 1.5))),
        ],
      ),
    );
  }
}

class _CodeBlock extends StatelessWidget {
  final String code;
  const _CodeBlock({required this.code});
  @override
  Widget build(BuildContext context) {
        return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF22243F), borderRadius: BorderRadius.circular(12)),
      child: Text(code, style: const TextStyle(fontFamily: 'monospace', fontSize: 16, height: 1.5, color: Colors.white)),
    );
  }
}


// Updated to show inline error
class _LessonQuizPage extends StatelessWidget {
  final int? selectedOption;
  final int? incorrectOption;
  final ValueChanged<int?> onOptionSelected;

  const _LessonQuizPage({this.selectedOption, this.incorrectOption, required this.onOptionSelected});

  @override
  Widget build(BuildContext context) {
    const code = "if (x > 3) {\n  console.log(\"A\");\n} else {\n  console.log(\"B\");\n}";
    final bool isAnswerWrong = incorrectOption != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
            child: const Center(
              child: Text('¿Qué imprime este código si x = 5?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            ),
          ),
          const SizedBox(height: 24),
          const _CodeBlock(code: code),
          const SizedBox(height: 32),
          _AnswerOption(text: 'A', isSelected: selectedOption == 0, status: selectedOption == 0 ? (isAnswerWrong ? AnswerStatus.incorrect : AnswerStatus.neutral) : AnswerStatus.neutral, onTap: () => onOptionSelected(0)),
          const SizedBox(height: 16),
          _AnswerOption(text: 'B', isSelected: selectedOption == 1, status: selectedOption == 1 ? (isAnswerWrong ? AnswerStatus.incorrect : AnswerStatus.neutral) : AnswerStatus.neutral, onTap: () => onOptionSelected(1)),
          const SizedBox(height: 16),
          _AnswerOption(text: 'Nada', isSelected: selectedOption == 2, status: selectedOption == 2 ? (isAnswerWrong ? AnswerStatus.incorrect : AnswerStatus.neutral) : AnswerStatus.neutral, onTap: () => onOptionSelected(2)),
          const SizedBox(height: 24),
          if (isAnswerWrong)
            const Text(
              'Explicación: La condición `x > 3` es verdadera porque `5 > 3`. Por lo tanto, el código dentro del bloque `if` se ejecuta, imprimiendo "A".',
              style: TextStyle(color: AppColors.red, fontSize: 16),
            ),
        ],
      ),
    );
  }
}

enum AnswerStatus { neutral, correct, incorrect }

class _AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final AnswerStatus status;

  const _AnswerOption({required this.text, required this.isSelected, required this.onTap, this.status = AnswerStatus.neutral});

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    IconData? trailingIcon;
    Color iconColor;

    switch (status) {
      case AnswerStatus.correct:
        borderColor = AppColors.green;
        trailingIcon = Icons.check_circle;
        iconColor = AppColors.green;
        break;
      case AnswerStatus.incorrect:
        borderColor = AppColors.red;
        trailingIcon = Icons.cancel;
        iconColor = AppColors.red;
        break;
      case AnswerStatus.neutral:
      default:
        borderColor = isSelected ? AppColors.green : Colors.transparent;
        trailingIcon = isSelected ? Icons.check_circle : null;
        iconColor = AppColors.green;
        break;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            if (trailingIcon != null) Icon(trailingIcon, color: iconColor),
          ],
        ),
      ),
    );
  }
}

