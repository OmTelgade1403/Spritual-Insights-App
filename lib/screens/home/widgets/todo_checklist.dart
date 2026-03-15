import 'package:flutter/material.dart';
import '../../../config/theme.dart';

class TodoChecklist extends StatefulWidget {
  const TodoChecklist({super.key});

  @override
  State<TodoChecklist> createState() => _TodoChecklistState();
}

class _TodoChecklistState extends State<TodoChecklist> {
  final List<Map<String, dynamic>> todos = [
    {'title': 'Read 1 chapter of Gita', 'completed': false, 'icon': '📚'},
    {'title': 'Perform 108 Jap', 'completed': false, 'icon': '📿'},
    {'title': 'Morning Meditation', 'completed': false, 'icon': '🧘'},
    {'title': 'Chat with Sarthi AI', 'completed': false, 'icon': '🤖'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: AppTheme.gold.withValues(alpha: 0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✅ Daily Checklist',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppTheme.deepSaffron),
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: todos.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final todo = todos[index];
              return Row(
                children: [
                  CheckboxTheme(
                    data: CheckboxThemeData(
                      fillColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return AppTheme.deepSaffron;
                        }
                        return Colors.grey[300];
                      }),
                    ),
                    child: Checkbox(
                      value: todo['completed'],
                      onChanged: (value) {
                        setState(() {
                          todos[index]['completed'] = value ?? false;
                        });
                      },
                    ),
                  ),
                  Text(todo['icon'], style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      todo['title'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            decoration: todo['completed']
                                ? TextDecoration.lineThrough
                                : null,
                            color: todo['completed']
                                ? Colors.grey[400]
                                : AppTheme.darkSpiritBlue,
                          ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
