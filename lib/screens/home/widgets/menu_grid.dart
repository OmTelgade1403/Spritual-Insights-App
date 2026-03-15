import 'package:flutter/material.dart';
import '../../../config/theme.dart';

class MenuGrid extends StatelessWidget {
  final Function(String) onMenuTapped;

  const MenuGrid({super.key, required this.onMenuTapped});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'title': 'Books & Parayan', 'icon': '📚', 'color': Color(0xFFFFCDD2)},
      {'title': 'Kids Section', 'icon': '🧸', 'color': Color(0xFFE1BEE7)},
      {'title': 'Videos', 'icon': '🎬', 'color': Color(0xFFBBDEFB)},
      {'title': 'Audios', 'icon': '🎧', 'color': Color(0xFFC8E6C9)},
      {'title': 'Jap Mala', 'icon': '📿', 'color': Color(0xFFFFECB3)},
      {'title': 'Sarthi AI', 'icon': '🤖', 'color': Color(0xFFF8BBD0)},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Explore', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () => onMenuTapped(item['title'] as String),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: (item['color'] as Color).withValues(alpha: 0.3),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item['icon'] as String,
                      style: const TextStyle(fontSize: 32),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['title'] as String,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.darkSpiritBlue,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
