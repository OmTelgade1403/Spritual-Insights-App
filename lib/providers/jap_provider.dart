import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:async';
import 'dart:math';
import '../models/jap_log_model.dart';
import '../models/jap_settings_model.dart';
import '../services/alarm_service.dart';

class JapProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AlarmService _alarmService = AlarmService();

  int _todayCount = 0;
  int _malaCount = 0;
  int _goal = 108;
  String _mantra = 'Hare Krishna';
  bool _alarmEnabled = false;
  int _alarmHour = 6;
  int _alarmMinute = 0;
  bool _audioEnabled = false;
  String _audioUrl = '';
  final List<JapLog> _japLogs = [];
  JapSettings? _settings;
  String? _lastAlarmId;
  Map<String, int> _dailyCountHistory = {}; // Track daily counts by date

  int get todayCount => _todayCount;
  int get malaCount => _malaCount;
  int get goal => _goal;
  String get mantra => _mantra;
  bool get alarmEnabled => _alarmEnabled;
  int get alarmHour => _alarmHour;
  int get alarmMinute => _alarmMinute;
  bool get audioEnabled => _audioEnabled;
  String get audioUrl => _audioUrl;
  List<JapLog> get japLogs => _japLogs;
  JapSettings? get settings => _settings;
  Map<String, int> get dailyCountHistory => _dailyCountHistory;
  double get progress => _goal > 0 ? (_todayCount / _goal) : 0;
  int get remainingCount => max(_goal - _todayCount, 0);
  int get malaWeekProgress => _getDaysSinceLastMala();

  Future<void> initializeJapTracking(String userId) async {
    await fetchSettings(userId);
    await fetchTodayCount(userId);
    await fetchMalaCount(userId);
    await fetchWeeklyCountHistory(userId);

    // Schedule alarm if enabled in settings
    if (_settings != null && _settings!.alarmEnabled && _lastAlarmId == null) {
      _scheduleAlarm(_settings!);
    }
  }

  /// Fetch user's jap settings from Firestore
  Future<void> fetchSettings(String userId) async {
    try {
      final settingsRef = _firestore
          .collection('users')
          .doc(userId)
          .collection('settings')
          .doc('jap_settings');

      final snapshot = await settingsRef.get();

      if (snapshot.exists) {
        _settings = JapSettings.fromMap(snapshot.data()!, userId);
        _mantra = _settings!.mantra;
        _goal = _settings!.dailyTarget;
        _alarmEnabled = _settings!.alarmEnabled;
        _alarmHour = _settings!.alarmHour;
        _alarmMinute = _settings!.alarmMinute;
        _audioEnabled = _settings!.audioEnabled;
        _audioUrl = _settings!.audioUrl;
        debugPrint('✅ Jap settings loaded: $_mantra, target: $_goal');
      } else {
        // Create default settings
        _settings = JapSettings.empty(userId);
        await settingsRef.set(_settings!.toMap());
        debugPrint('✅ Default jap settings created');
      }
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error fetching jap settings: $e');
    }
  }

  /// Save jap settings to Firestore
  Future<bool> saveSettings(
    String userId, {
    String? mantra,
    int? dailyTarget,
    bool? alarmEnabled,
    int? alarmHour,
    int? alarmMinute,
    bool? audioEnabled,
    String? audioUrl,
  }) async {
    try {
      final updatedSettings = (_settings ?? JapSettings.empty(userId)).copyWith(
        mantra: mantra,
        dailyTarget: dailyTarget,
        alarmEnabled: alarmEnabled,
        alarmHour: alarmHour,
        alarmMinute: alarmMinute,
        audioEnabled: audioEnabled,
        audioUrl: audioUrl,
      );

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('settings')
          .doc('jap_settings')
          .set(updatedSettings.toMap());

      _settings = updatedSettings;
      _mantra = updatedSettings.mantra;
      _goal = updatedSettings.dailyTarget;
      _alarmEnabled = updatedSettings.alarmEnabled;
      _alarmHour = updatedSettings.alarmHour;
      _alarmMinute = updatedSettings.alarmMinute;
      _audioEnabled = updatedSettings.audioEnabled;
      _audioUrl = updatedSettings.audioUrl;

      // Reschedule alarm if time changed
      if (alarmEnabled != null || alarmHour != null || alarmMinute != null) {
        _alarmService.cancelAllAlarms();
        if (updatedSettings.alarmEnabled) {
          _scheduleAlarm(updatedSettings);
        }
      }

      debugPrint('✅ Jap settings saved successfully');
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ Error saving jap settings: $e');
      return false;
    }
  }

  /// Schedule alarm for jap reminder
  void _scheduleAlarm(JapSettings settings) {
    try {
      _alarmService
          .scheduleJapReminder(
        hour: settings.alarmHour,
        minute: settings.alarmMinute,
        mantra: settings.mantra,
        onTrigger: () {
          debugPrint('🔔 Jap reminder triggered!');
          notifyListeners(); // Trigger UI update
        },
        repeatDaily: true,
      )
          .then((timerId) {
        _lastAlarmId = timerId;
        debugPrint('✅ Alarm scheduled: $timerId');
      });
    } catch (e) {
      debugPrint('❌ Error scheduling alarm: $e');
    }
  }

  Future<void> fetchTodayCount(String userId) async {
    try {
      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);

      final snapshot = await _firestore
          .collection('jap_logs')
          .where('userId', isEqualTo: userId)
          .where('date', isGreaterThanOrEqualTo: startOfDay.toIso8601String())
          .get();

      _todayCount = 0;
      _malaCount = 0;

      for (var doc in snapshot.docs) {
        final count = doc['count'] as int? ?? 0;
        _todayCount += count;
        _malaCount += count ~/ 108;
      }

      _dailyCountHistory[startOfDay.toIso8601String()] = _todayCount;

      debugPrint(
          '✅ Jap count fetched - Today: $_todayCount, Mala: $_malaCount');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error fetching today count: $e');
    }
  }

  /// Fetch weekly count history for visual tracking
  Future<void> fetchWeeklyCountHistory(String userId) async {
    try {
      final now = DateTime.now();
      final sevenDaysAgo =
          DateTime(now.year, now.month, now.day).subtract(Duration(days: 7));

      final snapshot = await _firestore
          .collection('jap_logs')
          .where('userId', isEqualTo: userId)
          .where('date', isGreaterThanOrEqualTo: sevenDaysAgo.toIso8601String())
          .get();

      _dailyCountHistory.clear();

      for (var doc in snapshot.docs) {
        final dateStr = doc['date'] as String? ?? '';
        final count = doc['count'] as int? ?? 0;
        _dailyCountHistory[dateStr] =
            (_dailyCountHistory[dateStr] ?? 0) + count;
      }

      debugPrint(
          '✅ Weekly count history fetched: ${_dailyCountHistory.length}');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error fetching weekly count history: $e');
    }
  }

  Future<void> fetchMalaCount(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('jap_logs')
          .where('userId', isEqualTo: userId)
          .get();

      int totalCount = 0;
      for (var doc in snapshot.docs) {
        totalCount += doc['count'] as int? ?? 0;
      }

      _malaCount = totalCount ~/ 108;
      debugPrint('✅ Mala count updated: $_malaCount');
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error fetching mala count: $e');
      debugPrint(e.toString());
    }
  }

  Future<void> addJapCount(String userId, int count) async {
    try {
      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);

      // Update UI immediately (optimistic update)
      _todayCount += count;
      _malaCount = _todayCount ~/ 108;
      _dailyCountHistory[startOfDay.toIso8601String()] = _todayCount;
      notifyListeners(); // Notify immediately for responsive UI

      bool completedMala = _todayCount > 0 &&
          _todayCount % 108 == 0 &&
          (_todayCount - count) % 108 != 0;

      // Update Firebase in background
      final snapshot = await _firestore
          .collection('jap_logs')
          .where('userId', isEqualTo: userId)
          .where('date', isGreaterThanOrEqualTo: startOfDay.toIso8601String())
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        await snapshot.docs.first.reference.update({
          'count': FieldValue.increment(count),
        });
      } else {
        await _firestore.collection('jap_logs').add({
          'userId': userId,
          'count': count,
          'mantra': _mantra,
          'date': startOfDay.toIso8601String(),
        });
      }

      // Update user streak and total jap count
      await _firestore.collection('users').doc(userId).update({
        'totalJapCount': FieldValue.increment(count),
        'lastJapDate': startOfDay.toIso8601String(),
      });

      if (completedMala) {
        debugPrint('🎉 Mala #${_malaCount} completed!');
      }
    } catch (e) {
      debugPrint('Error adding jap count: $e');
      // Revert optimistic update on error
      _todayCount -= count;
      _malaCount = _todayCount ~/ 108;
      notifyListeners();
    }
  }

  void setGoal(int goal) {
    _goal = goal;
    notifyListeners();
  }

  void setMantra(String mantra) {
    _mantra = mantra;
    notifyListeners();
  }

  void resetTodayCount() {
    _todayCount = 0;
    notifyListeners();
  }

  /// Get days remaining to complete next mala in ongoing week
  int _getDaysSinceLastMala() {
    return _todayCount ~/ 108;
  }

  /// Get count for specific date
  int getCountForDate(String dateStr) {
    return _dailyCountHistory[dateStr] ?? 0;
  }

  /// Get daily goal completion status
  bool isDailyGoalMet() {
    return _todayCount >= _goal;
  }

  /// Dispose method to cleanup alarms
  @override
  void dispose() {
    _alarmService.cancelAllAlarms();
    super.dispose();
  }
}
