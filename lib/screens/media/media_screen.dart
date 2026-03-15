import 'package:flutter/material.dart';
import '../../config/theme.dart';

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.calmWhite,
      appBar: AppBar(
        title: const Text('🎬 Media'),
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
                      onTap: () => setState(() => _selectedTabIndex = 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: _selectedTabIndex == 0
                                  ? AppTheme.deepSaffron
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          '🎧 Audio',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: _selectedTabIndex == 0
                                        ? AppTheme.deepSaffron
                                        : Colors.grey,
                                  ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTabIndex = 1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: _selectedTabIndex == 1
                                  ? AppTheme.deepSaffron
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          '🎬 Video',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: _selectedTabIndex == 1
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
              child: _selectedTabIndex == 0
                  ? _buildAudioContent()
                  : _buildVideoContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAudioContent() {
    final audios = [
      {'title': 'Vishnu Sahasranama', 'duration': '32:45', 'icon': '🎵'},
      {'title': 'Hanuman Chalisa', 'duration': '15:20', 'icon': '🎵'},
      {'title': 'Gayatri Mantra', 'duration': '5:30', 'icon': '🎵'},
      {'title': 'Meditation for Peace', 'duration': '20:00', 'icon': '🎵'},
      {'title': 'Krishna Bhajan', 'duration': '8:15', 'icon': '🎵'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: audios.length,
      itemBuilder: (context, index) {
        final audio = audios[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.play_circle_filled,
                color: AppTheme.deepSaffron,
                size: 40,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      audio['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      audio['duration'] as String,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVideoContent() {
    final videos = [
      {
        'title': 'Gita Explained - Chapter 1',
        'thumbnail': '📹',
        'views': '12K',
      },
      {'title': 'Krishna Leela Stories', 'thumbnail': '📹', 'views': '8K'},
      {'title': 'Yoga for Spiritual Growth', 'thumbnail': '📹', 'views': '15K'},
      {
        'title': 'Ancient Wisdom for Modern Life',
        'thumbnail': '📹',
        'views': '22K',
      },
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
            ],
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.deepSaffron.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    video['thumbnail'] as String,
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.8),
                        Colors.transparent,
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        video['title'] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${video['views']} views',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: Icon(
                  Icons.play_circle_filled,
                  color: AppTheme.deepSaffron,
                  size: 40,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
