import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder.dart';
import 'notification_service.dart';

class ReminderService {
  static final ReminderService _instance = ReminderService._internal();
  factory ReminderService() => _instance;
  ReminderService._internal();

  static const String _storageKey = 'reminders';
  final NotificationService _notificationService = NotificationService();

  Future<List<Reminder>> getReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final String? remindersJson = prefs.getString(_storageKey);

    if (remindersJson == null) {
      return [];
    }

    final List<dynamic> decoded = json.decode(remindersJson) as List<dynamic>;
    return decoded
        .map((json) => Reminder.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> addReminder(Reminder reminder) async {
    final reminders = await getReminders();
    reminders.add(reminder);
    await _saveReminders(reminders);

    // Schedule notification
    final notificationId = int.parse(reminder.id);
    await _notificationService.scheduleNotification(
      id: notificationId,
      title: reminder.title,
      body: reminder.description ?? 'Reminder',
      scheduledDate: reminder.scheduledTime,
    );
  }

  Future<void> updateReminder(Reminder reminder) async {
    final reminders = await getReminders();
    final index = reminders.indexWhere((r) => r.id == reminder.id);

    if (index != -1) {
      reminders[index] = reminder;
      await _saveReminders(reminders);

      // Reschedule notification
      final notificationId = int.parse(reminder.id);
      await _notificationService.cancelNotification(notificationId);

      if (!reminder.isCompleted &&
          reminder.scheduledTime.isAfter(DateTime.now())) {
        await _notificationService.scheduleNotification(
          id: notificationId,
          title: reminder.title,
          body: reminder.description ?? 'Reminder',
          scheduledDate: reminder.scheduledTime,
        );
      }
    }
  }

  Future<void> deleteReminder(String id) async {
    final reminders = await getReminders();
    reminders.removeWhere((r) => r.id == id);
    await _saveReminders(reminders);

    // Cancel notification
    final notificationId = int.parse(id);
    await _notificationService.cancelNotification(notificationId);
  }

  Future<void> toggleReminderCompletion(String id) async {
    final reminders = await getReminders();
    final index = reminders.indexWhere((r) => r.id == id);

    if (index != -1) {
      final reminder = reminders[index];
      reminders[index] = reminder.copyWith(isCompleted: !reminder.isCompleted);
      await _saveReminders(reminders);

      // Cancel notification if completed
      if (reminders[index].isCompleted) {
        final notificationId = int.parse(id);
        await _notificationService.cancelNotification(notificationId);
      }
    }
  }

  Future<void> _saveReminders(List<Reminder> reminders) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> jsonList = reminders
        .map((r) => r.toJson())
        .toList();
    await prefs.setString(_storageKey, json.encode(jsonList));
  }
}
