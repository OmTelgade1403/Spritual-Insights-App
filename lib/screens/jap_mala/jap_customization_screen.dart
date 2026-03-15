import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../providers/jap_provider.dart';
import '../../providers/auth_provider.dart';

class JapCustomizationScreen extends StatefulWidget {
  const JapCustomizationScreen({super.key});

  @override
  State<JapCustomizationScreen> createState() => _JapCustomizationScreenState();
}

class _JapCustomizationScreenState extends State<JapCustomizationScreen> {
  late TextEditingController _mantraController;
  late TextEditingController _targetController;
  late TextEditingController _alarmHourController;
  late TextEditingController _alarmMinuteController;
  bool _alarmEnabled = false;
  bool _audioEnabled = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final japProvider = context.read<JapProvider>();
    _mantraController = TextEditingController(text: japProvider.mantra);
    _targetController =
        TextEditingController(text: japProvider.goal.toString());
    _alarmHourController =
        TextEditingController(text: japProvider.alarmHour.toString());
    _alarmMinuteController =
        TextEditingController(text: japProvider.alarmMinute.toString());
    _alarmEnabled = japProvider.alarmEnabled;
    _audioEnabled = japProvider.audioEnabled;
  }

  @override
  void dispose() {
    _mantraController.dispose();
    _targetController.dispose();
    _alarmHourController.dispose();
    _alarmMinuteController.dispose();
    super.dispose();
  }

  void _saveSettings() async {
    if (_mantraController.text.isEmpty || _targetController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final authProvider = context.read<AuthProvider>();
    final japProvider = context.read<JapProvider>();

    if (authProvider.user != null) {
      final success = await japProvider.saveSettings(
        authProvider.user!.uid,
        mantra: _mantraController.text,
        dailyTarget: int.tryParse(_targetController.text) ?? 108,
        alarmEnabled: _alarmEnabled,
        alarmHour: int.tryParse(_alarmHourController.text) ?? 6,
        alarmMinute: int.tryParse(_alarmMinuteController.text) ?? 0,
        audioEnabled: _audioEnabled,
      );

      if (success && mounted) {
        // Show success dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('✅ Settings Saved'),
            content: const Text(
              'Your jap customization has been saved successfully!\n\nChanges will be applied immediately.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text('Done'),
              ),
            ],
          ),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error saving settings'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.calmWhite,
      appBar: AppBar(
        title: const Text('⚙️ Customize Your Jap'),
        backgroundColor: AppTheme.calmWhite,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.deepSaffron.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.deepSaffron.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.orange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Make changes below and click Save to apply them',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Mantra Section
                Text(
                  '📿 Mantra',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _mantraController,
                  decoration: InputDecoration(
                    hintText: 'Enter your mantra',
                    prefixIcon: const Icon(Icons.textsms),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: AppTheme.deepSaffron.withValues(alpha: 0.3),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: AppTheme.deepSaffron,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Target Section
                Text(
                  '🎯 Daily Target',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _targetController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'Enter target count',
                    prefixIcon: const Icon(Icons.track_changes),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: AppTheme.deepSaffron.withValues(alpha: 0.3),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: AppTheme.deepSaffron,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Alarm Section
                Text(
                  '⏰ Daily Reminder',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Enable Alarm'),
                    const Spacer(),
                    Switch(
                      value: _alarmEnabled,
                      onChanged: (value) {
                        setState(() {
                          _alarmEnabled = value;
                        });
                      },
                      activeColor: AppTheme.deepSaffron,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (_alarmEnabled)
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _alarmHourController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Hour',
                            suffixText: 'h',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _alarmMinuteController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Minute',
                            suffixText: 'm',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 24),

                // Audio Section
                Text(
                  '🎵 Audio Playback',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Enable Audio'),
                    const Spacer(),
                    Switch(
                      value: _audioEnabled,
                      onChanged: (value) {
                        setState(() {
                          _audioEnabled = value;
                        });
                      },
                      activeColor: AppTheme.deepSaffron,
                    ),
                  ],
                ),
                if (_audioEnabled)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.blue.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.audio_file, color: Colors.blue),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Audio will play at the selected alarm time',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 32),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _saveSettings,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.deepSaffron,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            '💾 Save Settings',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
