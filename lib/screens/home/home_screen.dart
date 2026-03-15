import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../providers/jap_provider.dart';
import '../jap_mala/jap_screen.dart';
import '../books/books_screen.dart';
import '../media/media_screen.dart';
import '../kids/kids_section.dart';
import '../progress/progress_screen.dart';
import 'widgets/daily_inspiration_card.dart';
import 'widgets/todo_checklist.dart';
import 'widgets/menu_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    final authProvider = context.read<AuthProvider>();
    final userProvider = context.read<UserProvider>();
    final japProvider = context.read<JapProvider>();

    if (authProvider.user != null) {
      await userProvider.fetchUser(authProvider.user!.uid);
      await japProvider.initializeJapTracking(authProvider.user!.uid);
      await userProvider.updateStreak(authProvider.user!.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.calmWhite,
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBody() {
    if (_currentIndex == 0) {
      return _buildHomeContent();
    } else if (_currentIndex == 1) {
      return const MediaScreen();
    } else if (_currentIndex == 2) {
      return const JapScreen();
    } else if (_currentIndex == 3) {
      return const ProgressScreen();
    }
    return _buildHomeContent();
  }

  Widget _buildHomeContent() {
    return Consumer2<UserProvider, JapProvider>(
      builder: (context, userProvider, japProvider, _) {
        final user = userProvider.currentUser;

        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Top App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Navigate to profile
                        },
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: AppTheme.deepSaffron,
                          child: Text(
                            user?.fullName.isNotEmpty == true
                                ? user!.fullName[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            'Namaste, ${user?.fullName ?? "Friend"} 🙏',
                            style: Theme.of(context).textTheme.headlineSmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.ruddyRed.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Text('🔥'),
                            const SizedBox(width: 4),
                            Text(
                              '${user?.streakCount ?? 0}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Daily Inspiration
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: DailyInspirationCard(),
                ),
                // To-Do & Reminders
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: TodoChecklist(),
                ),
                // Grid Menu
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: MenuGrid(onMenuTapped: _handleMenuTap),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleMenuTap(String category) {
    switch (category) {
      case 'Books & Parayan':
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const BooksScreen()));
        break;
      case 'Kids Section':
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const KidsSection()));
        break;
      case 'Videos':
        setState(() => _currentIndex = 1);
        break;
      case 'Audios':
        setState(() => _currentIndex = 1);
        break;
      case 'Jap Mala':
        setState(() => _currentIndex = 2);
        break;
    }
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.play_circle_outline),
            activeIcon: const Icon(Icons.play_circle),
            label: 'Media',
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.deepSaffron,
              ),
              child: const Center(
                child: Icon(Icons.favorite, color: Colors.white, size: 26),
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.emoji_events_outlined),
            activeIcon: const Icon(Icons.emoji_events),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}
