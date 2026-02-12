import 'package:flutter/material.dart';
import 'package:learncode_app/utils/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Data model for a post
class PostData {
  final String name;
  final String level;
  final String time;
  final String content;
  final String? achievement;
  int likes;
  int comments;

  PostData({
    required this.name,
    required this.level,
    required this.time,
    required this.content,
    this.achievement,
    this.likes = 0,
    this.comments = 0,
  });
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  // Manage the list of posts in the state
  final List<PostData> _posts = [
    PostData(
      name: 'María García',
      level: 'Nv.8',
      time: 'hace 2h',
      content: '¡Acabo de completar mi primer proyecto con React! 🎉 Me tomó 3 semanas pero finalmente entiendo los hooks.',
      achievement: 'Primer Proyecto React',
      likes: 42,
      comments: 8,
    ),
    PostData(
      name: 'Carlos Mendoza',
      level: 'Nv.5',
      time: 'hace 4h',
      content: '¿Alguien tiene tips para optimizar bucles en JavaScript? Estoy trabajando en un ejercicio de arrays y va muy lento',
      likes: 28,
      comments: 15,
    ),
  ];

  // Corrected _addPost to be async and fetch the current user
  Future<void> _addPost(String content) async {
    if (content.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final String currentUsername = prefs.getString('current_user') ?? 'Usuario'; // Fetch current user

    setState(() {
      _posts.insert(
        0,
        PostData(
          name: currentUsername, // Use the fetched username
          level: 'Nv.5', // This could also be fetched if stored
          time: 'ahora',
          content: content,
          likes: 0,
          comments: 0,
        ),
      );
    });
  }

  void _showAddPostDialog() {
    final TextEditingController postController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.darkBlue,
          title: const Text('Crear un nuevo post'),
          content: TextField(
            controller: postController,
            autofocus: true,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText: '¿Qué estás pensando?',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                _addPost(postController.text);
                Navigator.pop(context);
              },
              child: const Text('Publicar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // The main Scaffold now wraps the UI to allow for a FAB
    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.pink, AppColors.primaryPurple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          bottom: false, // SafeArea is handled by the Scaffold
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.darkNavy,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: _buildContent(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPostDialog,
        backgroundColor: AppColors.primaryPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildHeader() {
    // This part is self-contained and doesn't need state
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Comunidad', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(25)),
                child: const Icon(Icons.group_add, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('¡Conecta con otros programadores!', style: TextStyle(fontSize: 16, color: Colors.white)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildStatCard(icon: Icons.people, label: 'Miembros', value: '12.5K')),
              const SizedBox(width: 16),
              Expanded(child: _buildStatCard(icon: Icons.trending_up, label: 'Activos hoy', value: '2.3K')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          children: [
            const Icon(Icons.trending_up, color: AppColors.pink),
            const SizedBox(width: 8),
            const Text('Temas populares', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildTopicCard(icon: Icons.lightbulb, title: 'Tips de JavaScript', posts: 145),
              const SizedBox(width: 12),
              _buildTopicCard(icon: Icons.emoji_events, title: 'Retos Semanales', posts: 89),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            const Icon(Icons.feed, color: AppColors.orange),
            const SizedBox(width: 8),
            const Text('Feed de la comunidad', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: const Row(children: [Text('Ver todo', style: TextStyle(color: AppColors.cyan)), Icon(Icons.chevron_right, color: AppColors.cyan)]),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // The feed is now built from the state list
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _posts.length,
          itemBuilder: (context, index) {
            final post = _posts[index];
            return _buildPostCard(post: post);
          },
          separatorBuilder: (context, index) => const SizedBox(height: 16),
        ),
      ],
    );
  }

   Widget _buildStatCard({required IconData icon, required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.white70)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildTopicCard({required IconData icon, required String title, required int posts}) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.darkBlue, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: AppColors.orange.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.orange),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 4),
                Text('$posts posts', style: const TextStyle(fontSize: 12, color: Colors.white54)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard({required PostData post}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.darkBlue, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(color: AppColors.cyan, borderRadius: BorderRadius.circular(25)),
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(post.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.primaryPurple, borderRadius: BorderRadius.circular(8)),
                          child: Text(post.level, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(post.time, style: const TextStyle(fontSize: 12, color: Colors.white54)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(post.content, style: const TextStyle(fontSize: 15, color: Colors.white, height: 1.5)),
          if (post.achievement != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.cyan, AppColors.primaryPurple], begin: Alignment.centerLeft, end: Alignment.centerRight),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.code, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Logro desbloqueado', style: TextStyle(fontSize: 12, color: Colors.white70)),
                        Text(post.achievement!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              _buildActionButton(icon: Icons.favorite_border, label: '${post.likes}', onPressed: () {}),
              const SizedBox(width: 24),
              _buildActionButton(icon: Icons.comment_outlined, label: '${post.comments}', onPressed: () {}),
              const Spacer(),
              IconButton(icon: const Icon(Icons.share_outlined, color: Colors.white54), onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, required String label, required VoidCallback onPressed}) {
    return GestureDetector(
      onTap: onPressed,
      child: Row(
        children: [
          Icon(icon, color: Colors.white54, size: 20),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.white54)),
        ],
      ),
    );
  }
}
