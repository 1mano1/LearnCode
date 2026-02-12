import 'package:flutter/material.dart';
import 'package:learncode_app/utils/app_colors.dart';

enum LessonStatus { completed, inProgress, locked }

class LessonItem extends StatelessWidget {
  final String title;
  final String xp;
  final LessonStatus status;
  final double progress; // 0.0 to 1.0

  const LessonItem({
    super.key,
    required this.title,
    required this.xp,
    required this.status,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    bool isLocked = status == LessonStatus.locked;

    // The main card content, now without the icon
    return Opacity(
      opacity: isLocked ? 0.5 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('$xp XP disponibles', style: const TextStyle(color: AppColors.textFaded)),
                    ],
                  ),
                ),
                _buildStatusChip(),
              ],
            ),
            // Don't show progress for locked items
            if (!isLocked) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text('Progreso', style: TextStyle(color: AppColors.textFaded)),
                  const Spacer(),
                  Text('${(progress * 100).toInt()}%', style: const TextStyle(color: AppColors.textFaded)),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: AppColors.background.withOpacity(0.5),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.teal), // Using teal from the screenshot
                borderRadius: BorderRadius.circular(8),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    String text;
    Color color;

    switch (status) {
      case LessonStatus.completed:
        text = 'Completado';
        color = AppColors.green;
        break;
      case LessonStatus.inProgress:
        text = 'En progreso';
        color = AppColors.orange;
        break;
      case LessonStatus.locked:
        text = 'Bloqueado';
        color = AppColors.textFaded;
        break;
    }

    // A locked lesson doesn't need a chip, just the title is enough
    if (status == LessonStatus.locked) {
      return Text(text, style: TextStyle(color: color.withOpacity(0.7), fontWeight: FontWeight.bold));
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}
