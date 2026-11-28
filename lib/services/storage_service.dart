import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

/// سرویس ذخیره‌سازی ماندگار اطلاعات با استفاده از SharedPreferences
class StorageService {
  static const String _tasksKey = 'todo_tasks_list';
  static const String _darkModeKey = 'todo_dark_mode';

  /// بارگذاری لیست کارهای ذخیره‌شده از حافظه
  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final rawJson = prefs.getString(_tasksKey);

    if (rawJson == null || rawJson.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decoded = jsonDecode(rawJson) as List<dynamic>;
      return decoded
          .map((item) => Task.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      // در صورت خراب بودن داده قبلی، لیست خالی برگردانده می‌شود تا برنامه کرش نکند
      return [];
    }
  }

  /// ذخیره لیست کارها به صورت رشته JSON در حافظه
  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(tasks.map((task) => task.toJson()).toList());
    await prefs.setString(_tasksKey, encoded);
  }

  /// خواندن وضعیت انتخاب‌شده برای حالت تاریک (Dark Mode)
  Future<bool> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false;
  }

  /// ذخیره وضعیت حالت تاریک در حافظه
  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDark);
  }
}
