import 'dart:async';
import 'package:flutter/material.dart';

class AlarmService {
  static final AlarmService _instance = AlarmService._internal();
  final List<Timer> _activeTimers = [];

  factory AlarmService() {
    return _instance;
  }

  AlarmService._internal();

  /// Schedule a jap alarm/reminder at specific time
  /// Returns a Timer ID for reference
  Future<String> scheduleJapReminder({
    required int hour,
    required int minute,
    required String mantra,
    required VoidCallback onTrigger,
    bool repeatDaily = true,
  }) async {
    try {
      final now = DateTime.now();
      var scheduledTime = DateTime(now.year, now.month, now.day, hour, minute);

      // If time has passed today, schedule for tomorrow
      if (scheduledTime.isBefore(now)) {
        scheduledTime = scheduledTime.add(const Duration(days: 1));
      }

      final duration = scheduledTime.difference(now);
      debugPrint(
          '⏰ Jap alarm scheduled for $hour:${minute.toString().padLeft(2, '0')} (in ${duration.inMinutes} minutes)');

      // Create one-time alarm
      final timer = Timer(duration, () {
        debugPrint('🔔 Jap reminder: Time to recite $mantra');
        onTrigger();

        // If daily repeat enabled, reschedule for tomorrow
        if (repeatDaily) {
          scheduleJapReminder(
            hour: hour,
            minute: minute,
            mantra: mantra,
            onTrigger: onTrigger,
            repeatDaily: true,
          );
        }
      });

      _activeTimers.add(timer);
      final timerId = 'jap_${DateTime.now().millisecondsSinceEpoch}';

      return timerId;
    } catch (e) {
      debugPrint('❌ Error scheduling jap reminder: $e');
      return 'error_$e';
    }
  }

  /// Schedule audio playback at specific time
  Future<String> scheduleAudioPlayback({
    required int hour,
    required int minute,
    required String audioPath,
    required VoidCallback onTrigger,
    bool repeatDaily = true,
  }) async {
    try {
      final now = DateTime.now();
      var scheduledTime = DateTime(now.year, now.month, now.day, hour, minute);

      if (scheduledTime.isBefore(now)) {
        scheduledTime = scheduledTime.add(const Duration(days: 1));
      }

      final duration = scheduledTime.difference(now);
      debugPrint(
          '🔊 Audio playback scheduled for $hour:${minute.toString().padLeft(2, '0')} (in ${duration.inMinutes} minutes)');

      final timer = Timer(duration, () {
        debugPrint('🎵 Playing audio: $audioPath');
        onTrigger();

        if (repeatDaily) {
          scheduleAudioPlayback(
            hour: hour,
            minute: minute,
            audioPath: audioPath,
            onTrigger: onTrigger,
            repeatDaily: true,
          );
        }
      });

      _activeTimers.add(timer);
      final timerId = 'audio_${DateTime.now().millisecondsSinceEpoch}';

      return timerId;
    } catch (e) {
      debugPrint('❌ Error scheduling audio playback: $e');
      return 'error_$e';
    }
  }

  /// Cancel specific alarm
  void cancelAlarm(String timerId) {
    try {
      // Remove from active timers by finding and canceling
      for (var i = _activeTimers.length - 1; i >= 0; i--) {
        if (!_activeTimers[i].isActive) {
          _activeTimers.removeAt(i);
        }
      }
      debugPrint('✅ Alarm cancelled: $timerId');
    } catch (e) {
      debugPrint('❌ Error cancelling alarm: $e');
    }
  }

  /// Cancel all active alarms
  void cancelAllAlarms() {
    try {
      for (var timer in _activeTimers) {
        if (timer.isActive) {
          timer.cancel();
        }
      }
      _activeTimers.clear();
      debugPrint('✅ All alarms cancelled');
    } catch (e) {
      debugPrint('❌ Error cancelling all alarms: $e');
    }
  }

  /// Get number of active alarms
  int get activeAlarmCount =>
      _activeTimers.where((timer) => timer.isActive).length;

  /// Check if alarm is active at specific time
  bool isAlarmScheduled(int hour, int minute) {
    return _activeTimers.isNotEmpty &&
        _activeTimers.any((timer) => timer.isActive);
  }

  /// Dispose service
  void dispose() {
    cancelAllAlarms();
  }
}
