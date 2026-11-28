import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'screens/home_screen.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TodoApp());
}

/// ویجت ریشه برنامه؛ مدیریت تم روشن/تاریک و تنظیمات زبان فارسی و RTL
class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  final StorageService _storageService = StorageService();
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  /// بارگذاری وضعیت حالت تاریک ذخیره‌شده از SharedPreferences
  Future<void> _loadThemePreference() async {
    final savedDarkMode = await _storageService.loadDarkMode();
    if (!mounted) return;
    setState(() {
      _isDarkMode = savedDarkMode;
    });
  }

  /// جابه‌جایی بین حالت روشن و تاریک و ذخیره انتخاب کاربر
  Future<void> _toggleTheme() async {
    final nextMode = !_isDarkMode;
    setState(() {
      _isDarkMode = nextMode;
    });
    await _storageService.saveDarkMode(nextMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مدیریت کارهای روزانه',
      debugShowCheckedModeBanner: false,

      // تنظیمات کامل زبان فارسی و راست‌چین (RTL)
      locale: const Locale('fa', 'IR'),
      supportedLocales: const [
        Locale('fa', 'IR'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // تعریف تم روشن و تاریک با ThemeData
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // تضمین جهت راست‌چین در تمام صفحات برنامه
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },

      home: HomeScreen(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
        storageService: _storageService,
      ),
    );
  }
}
