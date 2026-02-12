import 'package:flutter/material.dart';
import 'package:learncode_app/screens/lesson_screen.dart';
import 'package:learncode_app/utils/app_colors.dart';
import 'package:learncode_app/widgets/lesson_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Data model for the lesson
class LessonData {
  final String title;
  final String xp;
  final LessonStatus status;
  final double progress;

  LessonData({required this.title, required this.xp, required this.status, required this.progress});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _username = 'Usuario';
  int _userXp = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // Method to reload data, can be called from other screens if needed
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? currentUser = prefs.getString('current_user');
    if (currentUser != null) {
      setState(() {
        _username = currentUser;
        _userXp = prefs.getInt('user_xp_$currentUser') ?? 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<LessonData> lessons = [
      LessonData(title: 'Tipos de variables', xp: '150', status: LessonStatus.completed, progress: 1.0),
      LessonData(title: 'Operadores', xp: '120', status: LessonStatus.completed, progress: 1.0),
      LessonData(title: 'Condicionales', xp: '80', status: LessonStatus.inProgress, progress: 0.6),
      LessonData(title: 'Bucles', xp: '100', status: LessonStatus.locked, progress: 0.0),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Ruta de aprendizaje', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text('Fundamentos de JavaScript', style: TextStyle(fontSize: 16, color: AppColors.textFaded)),
                  const SizedBox(height: 24),
                  _buildLessonList(context, lessons),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.headerGradientLeft, AppColors.headerGradientRight], stops: [0.05, 0.94], begin: Alignment.centerLeft, end: Alignment.centerRight),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.profileCircleBorder, width: 2)),
                child: const CircleAvatar(radius: 24, backgroundColor: AppColors.profileCircleBg, child: Icon(Icons.pets, color: Colors.white)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text('Hola,', style: TextStyle(fontSize: 16, color: Colors.white70)),
                  Text(_username, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: IconButton(icon: const Icon(Icons.school_outlined, size: 28, color: Colors.white), onPressed: () {}),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _StatCard(label: 'Racha', value: '12 días', iconColor: AppColors.rachaSquareColor)),
              const SizedBox(width: 16),
              Expanded(child: _StatCard(label: 'Puntos', value: '$_userXp XP', iconColor: AppColors.pointsSquareColor)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLessonList(BuildContext context, List<LessonData> lessons) {
    return Column(
      children: List.generate(lessons.length, (index) {
        final lesson = lessons[index];
        final isFirst = index == 0;
        final isLast = index == lessons.length - 1;
        final prevStatus = isFirst ? LessonStatus.locked : lessons[index - 1].status;
        return _TimelineLessonRow(
          lesson: lesson,
          isFirst: isFirst,
          isLast: isLast,
          prevStatus: prevStatus,
          onTap: () async {
            if (lesson.status == LessonStatus.inProgress) {
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonScreen()));
              // When we return from the lesson, reload the user data to show new XP
              _loadUserData();
            }
          },
        );
      }),
    );
  }
}

// --- HELPER WIDGETS ---

class _TimelineLessonRow extends StatelessWidget {
  final LessonData lesson;
  final bool isFirst;
  final bool isLast;
  final LessonStatus prevStatus;
  final VoidCallback? onTap;

  const _TimelineLessonRow({
    required this.lesson,
    required this.isFirst,
    required this.isLast,
    required this.prevStatus,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 60,
            child: _TimelineIndicator(isFirst: isFirst, isLast: isLast, status: lesson.status, prevStatus: prevStatus),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(16),
                child: LessonItem(
                  title: lesson.title,
                  xp: lesson.xp,
                  status: lesson.status,
                  progress: lesson.progress,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineIndicator extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final LessonStatus status;
  final LessonStatus prevStatus;

  const _TimelineIndicator({
    required this.isFirst,
    required this.isLast,
    required this.status,
    required this.prevStatus,
  });

  @override
  Widget build(BuildContext context) {
    final lineActiveColor = AppColors.timelineCompletedColor;
    final inProgressIconColor = AppColors.timelineInProgressCircleColor;
    
    Color iconBackgroundColor;
    IconData iconData;
    Color iconColor;

    switch (status) {
      case LessonStatus.completed:
        iconData = Icons.check_circle;
        iconColor = AppColors.background;
        iconBackgroundColor = lineActiveColor;
        break;
      case LessonStatus.inProgress:
        iconData = Icons.play_circle;
        iconColor = AppColors.background;
        iconBackgroundColor = inProgressIconColor;
        break;
      case LessonStatus.locked:
      default:
        iconData = Icons.lock;
        iconColor = AppColors.timelineLockedLineStartColor;
        iconBackgroundColor = Colors.transparent;
        break;
    }

    return Column(
      children: [
        Expanded(
          child: Container(
            width: 2,
            decoration: BoxDecoration(
              gradient: isFirst ? null : (prevStatus == LessonStatus.completed
                ? LinearGradient(colors: [lineActiveColor, lineActiveColor], begin: Alignment.topCenter, end: Alignment.bottomCenter)
                : LinearGradient(colors: [AppColors.timelineLockedLineStartColor, AppColors.timelineLockedLineEndColor], stops: const [0.25, 1.0], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: iconBackgroundColor,
            shape: BoxShape.circle,
            border: status == LessonStatus.locked ? Border.all(color: AppColors.timelineLockedLineStartColor, width: 2) : null,
          ),
          child: Icon(iconData, color: iconColor, size: 32),
        ),
        Expanded(
          child: Container(
            width: 2,
            decoration: BoxDecoration(
              gradient: isLast ? null : (status == LessonStatus.completed
                ? LinearGradient(colors: [lineActiveColor, lineActiveColor], begin: Alignment.topCenter, end: Alignment.bottomCenter)
                : LinearGradient(colors: [AppColors.timelineLockedLineStartColor, AppColors.timelineLockedLineEndColor], stops: const [0.25, 1.0], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color iconColor;
  const _StatCard({required this.label, required this.value, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(width: 30, height: 30, decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: iconColor)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}
