import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:just_audio/just_audio.dart';
import '../../config/theme.dart';
import '../../providers/jap_provider.dart';
import '../../providers/auth_provider.dart';
import 'jap_customization_screen.dart';

class JapScreen extends StatefulWidget {
  const JapScreen({super.key});

  @override
  State<JapScreen> createState() => _JapScreenState();
}

class _JapScreenState extends State<JapScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late AudioPlayer _audioPlayer;
  bool _audioReady = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    // Initialize audio player
    _audioPlayer = AudioPlayer();
    _initializeAudio();
  }

  Future<void> _initializeAudio() async {
    try {
      await _audioPlayer.setAsset(
        'audio/14_Gayatry_Mantra_-_klub_i_ogi_OUM.RU_-_Daria_-_klub_i_ogi_OUM.RU_(mp3.pm).mp3',
      );
      if (mounted) {
        setState(() {
          _audioReady = true;
        });
      }
    } catch (e) {
      debugPrint('Error loading audio: $e');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.calmWhite,
      appBar: AppBar(
        title: const Text('📿 Jap Mala'),
        backgroundColor: AppTheme.calmWhite,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              icon: const Icon(Icons.settings, color: AppTheme.deepSaffron),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const JapCustomizationScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Consumer2<JapProvider, AuthProvider>(
        builder: (context, japProvider, authProvider, _) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // Current Settings Display
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.deepSaffron.withValues(alpha: 0.1),
                            AppTheme.gold.withValues(alpha: 0.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.deepSaffron.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Mantra',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Colors.grey[600],
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    japProvider.mantra,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.deepSaffron,
                                        ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Daily Target',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Colors.grey[600],
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${japProvider.goal} counts',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.deepSaffron,
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (japProvider.alarmEnabled)
                                Row(
                                  children: [
                                    const Icon(Icons.alarm,
                                        color: Colors.orange),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${japProvider.alarmHour.toString().padLeft(2, '0')}:${japProvider.alarmMinute.toString().padLeft(2, '0')}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Colors.orange,
                                          ),
                                    ),
                                  ],
                                ),
                              if (japProvider.audioEnabled)
                                Row(
                                  children: [
                                    const Icon(Icons.volume_up,
                                        color: Colors.blue),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Audio Enabled',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Colors.blue,
                                          ),
                                    ),
                                  ],
                                ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const JapCustomizationScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Customize',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                        color: AppTheme.deepSaffron,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Mala Counter Display
                  Center(
                    child: Container(
                      width: 280,
                      height: 280,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(
                          color: japProvider.isDailyGoalMet()
                              ? Colors.green
                              : AppTheme.deepSaffron,
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (japProvider.isDailyGoalMet()
                                    ? Colors.green
                                    : AppTheme.deepSaffron)
                                .withValues(alpha: 0.2),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: GestureDetector(
                        onTap: () async {
                          await _animationController.forward();

                          // Play audio on each tap
                          if (_audioReady) {
                            _audioPlayer.seek(Duration.zero);
                            _audioPlayer.play();
                          }

                          if (authProvider.user != null) {
                            await japProvider.addJapCount(
                              authProvider.user!.uid,
                              1,
                            );

                            if (japProvider.todayCount > 0 &&
                                japProvider.todayCount % 108 == 0) {
                              if (mounted) {
                                _showMalaCompletionDialog();
                              }
                            }
                          }

                          await _animationController.reverse();
                        },
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                japProvider.isDailyGoalMet() ? '✨' : '🙏',
                                style: Theme.of(context).textTheme.displayLarge,
                              ),
                              const SizedBox(height: 20),
                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: japProvider.todayCount.toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayLarge
                                          ?.copyWith(
                                            color: japProvider.isDailyGoalMet()
                                                ? Colors.green
                                                : AppTheme.deepSaffron,
                                            fontSize: 64,
                                          ),
                                    ),
                                    TextSpan(
                                      text: '\n/ ${japProvider.goal}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Progress Bar with Status
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Today\'s Progress',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '${(japProvider.progress * 100).toStringAsFixed(0)}% • ${japProvider.remainingCount} to go',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: japProvider.isDailyGoalMet()
                                        ? Colors.green
                                        : Colors.grey,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: japProvider.progress.clamp(0.0, 1.0),
                            minHeight: 14,
                            backgroundColor: Colors.grey[300],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              japProvider.isDailyGoalMet()
                                  ? Colors.green
                                  : AppTheme.deepSaffron,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          japProvider.isDailyGoalMet()
                              ? '✅ Daily goal achieved!'
                              : '',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.green,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Malas Completed Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.gold.withValues(alpha: 0.15),
                            AppTheme.deepSaffron.withValues(alpha: 0.1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.gold.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Malas Completed',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              Text(
                                '🏆',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            japProvider.malaCount.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(
                                  color: AppTheme.deepSaffron,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Total Malas (108 repetitions each)',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey[600],
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Quick Stats
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            context,
                            icon: '📊',
                            title: 'Daily Avg',
                            value:
                                '${(japProvider.todayCount).toStringAsFixed(0)}',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            context,
                            icon: '🔥',
                            title: 'Streak Days',
                            value: '${japProvider.malaCount}',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.deepSaffron.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 6),
          Text(
            title,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepSaffron,
                ),
          ),
        ],
      ),
    );
  }

  void _showMalaCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 Mala Completed!'),
        content: const Text(
          'Congratulations! You have completed one full mala (108 repetitions).\n\nYour dedication to spiritual practice is inspiring. Keep it up!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}
