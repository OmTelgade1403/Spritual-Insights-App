import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../providers/user_provider.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  void _loadLeaderboard() async {
    final userProvider = context.read<UserProvider>();
    await userProvider.fetchLeaderboard();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.calmWhite,
      appBar: AppBar(
        title: const Text('🏆 Progress & Leaderboard'),
        backgroundColor: AppTheme.calmWhite,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Tab Bar
            Container(
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: _selectedTab == 0
                                  ? AppTheme.deepSaffron
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'My Progress',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: _selectedTab == 0
                                        ? AppTheme.deepSaffron
                                        : Colors.grey,
                                  ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = 1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: _selectedTab == 1
                                  ? AppTheme.deepSaffron
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'Leaderboard',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: _selectedTab == 1
                                        ? AppTheme.deepSaffron
                                        : Colors.grey,
                                  ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: _selectedTab == 0
                  ? _buildProgressContent()
                  : _buildLeaderboardContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressContent() {
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        final user = userProvider.currentUser;

        if (user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Statistics Cards
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text('🔥', style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(
                          '${user.streakCount}',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        Text(
                          'Streak Days',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text('📿', style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(
                          '${user.totalJapCount ~/ 108}',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        Text(
                          'Malas Done',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text('✨', style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(
                          '${user.totalJapCount}',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        Text(
                          'Total Japs',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Top 3 Players Chart
              Consumer<UserProvider>(
                builder: (context, userProvider, _) {
                  final top3 = userProvider.leaderboard.take(3).toList();

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🏆 Top 3 Performers',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 20),
                        if (top3.isNotEmpty)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              if (top3.length >= 2)
                                _buildTopPlayerCard(context, top3[1], 2, 0.8),
                              if (top3.isNotEmpty)
                                _buildTopPlayerCard(context, top3[0], 1, 1.0),
                              if (top3.length >= 3)
                                _buildTopPlayerCard(context, top3[2], 3, 0.6),
                            ],
                          )
                        else
                          SizedBox(
                            height: 150,
                            child: Center(
                              child: Text(
                                'No data yet',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.grey),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLeaderboardContent() {
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        if (userProvider.leaderboard.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: userProvider.leaderboard.length,
          itemBuilder: (context, index) {
            final user = userProvider.leaderboard[index];
            final rank = index + 1;

            Widget rankWidget;
            if (rank == 1) {
              rankWidget = Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                ),
                child: Text('👑', style: const TextStyle(fontSize: 20)),
              );
            } else if (rank == 2) {
              rankWidget = Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  shape: BoxShape.circle,
                ),
                child: Text('🥈', style: const TextStyle(fontSize: 20)),
              );
            } else if (rank == 3) {
              rankWidget = Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFFCD7F32),
                  shape: BoxShape.circle,
                ),
                child: Text('🥉', style: const TextStyle(fontSize: 20)),
              );
            } else {
              rankWidget = Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '#$rank',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                ),
              );
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: rank <= 3
                    ? Border.all(color: AppTheme.deepSaffron, width: 2)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  rankWidget,
                  const SizedBox(width: 12),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppTheme.deepSaffron,
                    child: Text(
                      user.fullName.isNotEmpty ? user.fullName[0] : 'U',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${user.totalJapCount} total japs',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.gold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${user.totalJapCount ~/ 108} 📿',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTopPlayerCard(
    BuildContext context,
    dynamic user,
    int rank,
    double scale,
  ) {
    String medal = rank == 1
        ? '👑'
        : rank == 2
            ? '🥈'
            : '🥉';
    Color medalColor = rank == 1
        ? Colors.amber
        : rank == 2
            ? Colors.blueGrey
            : Color(0xFFCD7F32);

    return Transform.scale(
      scale: scale,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: medalColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: medalColor.withValues(alpha: 0.3),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(medal, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: medalColor,
              child: Text(
                user.fullName.isNotEmpty ? user.fullName[0] : 'U',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              user.fullName.split(' ')[0],
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: medalColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${user.totalJapCount}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: medalColor,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
