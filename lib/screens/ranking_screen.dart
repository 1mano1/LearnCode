import 'package:flutter/material.dart';
import 'package:learncode_app/utils/app_colors.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.headerScoreGradientLeft, AppColors.headerScoreGradientRight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.star_border, color: Colors.white, size: 48),
            const SizedBox(height: 12),
            const Text('Clasificación Global', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 32),
            _buildPodium(), // Updated podium
            const SizedBox(height: 24),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.darkNavy,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    _buildInfoCard(),
                    const SizedBox(height: 16),
                    _buildRankingItem(position: 4, name: 'CodeXolo', xp: 3450, avatar: 'PETS', isCurrentUser: true), // Using string for icon logic
                    const SizedBox(height: 12),
                    _buildRankingItem(position: 5, name: 'ByteWarrior', xp: 3120, avatar: 'SWORD'),
                    const SizedBox(height: 12),
                    _buildRankingItem(position: 6, name: 'PixelPro', xp: 2890, avatar: 'PALETTE'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPodium() {
    return SizedBox(
      height: 250,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 20,
            bottom: 0,
            child: _buildPodiumCard(
              position: 2,
              name: 'CodeMaster',
              xp: 7820,
              emoji: '🧑‍💻',
              gradient: const [AppColors.podium2GradientStart, AppColors.podium2GradientEnd],
              borderColor: AppColors.podium2Border,
              height: 140,
            ),
          ),
          Positioned(
            right: 20,
            bottom: 0,
            child: _buildPodiumCard(
              position: 3,
              name: 'DevQueen',
              xp: 7350,
              emoji: '👑',
              gradient: const [AppColors.podium3GradientStart, AppColors.podium3GradientEnd],
              borderColor: AppColors.podium3Border,
              height: 140, // Adjusted height to match podium 2
            ),
          ),
          Positioned(
            bottom: 0,
            child: _buildPodiumCard(
              position: 1,
              name: 'TechNinja',
              xp: 8450,
              emoji: '🥷',
              gradient: const [AppColors.podium1GradientStart, AppColors.podium1GradientEnd],
              borderColor: AppColors.podium1Border,
              height: 180,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.sigueAsiGradientStart, AppColors.sigueAsiGradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: AppColors.primaryPurple, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.emoji_events, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('¡Sigue así!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                SizedBox(height: 4),
                Text('Solo necesitas 3,900 XP más para alcanzar a DevQueen y subir al puesto 3.', style: TextStyle(fontSize: 13, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildPodiumCard({
    required int position,
    required String name,
    required int xp,
    required String emoji,
    required List<Color> gradient,
    required Color borderColor,
    required double height,
  }) {
    const double topBlockSize = 80.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // The podium structure is now a single Stack
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            // Vertical bar, starting halfway down the top block
            Container(
              margin: const EdgeInsets.only(top: topBlockSize / 2),
              width: 110,
              height: height,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradient, begin: Alignment.topCenter, end: Alignment.bottomCenter),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: topBlockSize / 2 + 8),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: Center(child: Text('$position', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: gradient[0]))),
                  ),
                  const SizedBox(height: 8),
                  Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('$xp XP', style: const TextStyle(fontSize: 12, color: Colors.white70)),
                ],
              ),
            ),
            // Top block (the square with the emoji)
            Container(
              width: topBlockSize,
              height: topBlockSize,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradient, begin: Alignment.topCenter, end: Alignment.bottomCenter),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor, width: 2),
                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 40))),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRankingItem({required int position, required String name, required int xp, required String avatar, bool isCurrentUser = false}) {
    IconData iconData;
    switch(avatar) {
      case 'PETS': iconData = Icons.pets; break;
      case 'SWORD': iconData = Icons.shield; break; // Placeholder
      case 'PALETTE': iconData = Icons.palette; break;
      default: iconData = Icons.person;
    }
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkBlue,
        borderRadius: BorderRadius.circular(16),
        border: isCurrentUser ? Border.all(color: AppColors.cyan, width: 2) : null,
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text('$position', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white))),
          ),
          const SizedBox(width: 16),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(25)),
            child: Icon(iconData, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    if (isCurrentUser) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.cyan, borderRadius: BorderRadius.circular(8)),
                        child: const Text('Tú', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text('$xp XP', style: const TextStyle(fontSize: 14, color: Colors.white54)),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCurrentUser ? AppColors.green.withOpacity(0.2) : AppColors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(isCurrentUser ? Icons.trending_up : Icons.trending_down, color: isCurrentUser ? AppColors.green : AppColors.red),
          ),
        ],
      ),
    );
  }
}
