import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/storage_service.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';

/// صفحه اصلی برنامه شامل لیست کارها، تعداد کارهای باقی‌مانده و دکمه افزودن
class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final StorageService storageService;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.storageService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];
  bool _isLoading = true;

  /// محاسبه تعداد کارهای انجام‌نشده (باقی‌مانده)
  int get _remainingTasksCount =>
      _tasks.where((task) => !task.isDone).length;

  @override
  void initState() {
    super.initState();
    _loadInitialTasks();
  }

  /// بارگذاری کارهای ذخیره‌شده هنگام اجرای برنامه
  Future<void> _loadInitialTasks() async {
    final savedTasks = await widget.storageService.loadTasks();
    if (!mounted) return;
    setState(() {
      _tasks
        ..clear()
        ..addAll(savedTasks);
      _isLoading = false;
    });
  }

  /// ذخیره لیست فعلی کارها در SharedPreferences
  Future<void> _persistTasks() async {
    await widget.storageService.saveTasks(_tasks);
  }

  /// انتقال به صفحه افزودن کار جدید و دریافت نتیجه با Navigator.pop
  Future<void> _openAddTaskScreen() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTaskScreen(),
      ),
    );

    if (newTask != null) {
      setState(() {
        _tasks.insert(0, newTask);
      });
      await _persistTasks();

      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('کار جدید با موفقیت اضافه شد'),
            duration: Duration(seconds: 2),
          ),
        );
    }
  }

  /// انتقال به صفحه ویرایش کار و به‌روزرسانی آن در لیست و حافظه
  Future<void> _openEditTaskScreen(int index) async {
    final currentTask = _tasks[index];
    final updatedTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => AddTaskScreen(existingTask: currentTask),
      ),
    );

    if (updatedTask != null) {
      setState(() {
        _tasks[index] = updatedTask;
      });
      await _persistTasks();

      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('تغییرات کار ذخیره شد'),
            duration: Duration(seconds: 2),
          ),
        );
    }
  }

  /// تغییر وضعیت انجام‌شده / انجام‌نشده کار با Checkbox
  Future<void> _toggleTaskStatus(int index, bool? value) async {
    if (value == null) return;
    setState(() {
      _tasks[index] = _tasks[index].copyWith(isDone: value);
    });
    await _persistTasks();
  }

  /// حذف کار با Dismissible و نمایش SnackBar همراه با دکمه بازگردانی (Undo)
  Future<void> _deleteTask(int index) async {
    final removedTask = _tasks[index];

    setState(() {
      _tasks.removeAt(index);
    });
    await _persistTasks();

    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('کار «${removedTask.title}» حذف شد'),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: 'بازگردانی',
            onPressed: () {
              setState(() {
                final restoreIndex =
                    index <= _tasks.length ? index : _tasks.length;
                _tasks.insert(restoreIndex, removedTask);
              });
              _persistTasks();
            },
          ),
        ),
      );
  }

  /// ویجت حالت خالی (وقتی هیچ کاری در لیست وجود ندارد)
  Widget _buildEmptyState(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.checklist_rounded,
                size: 56,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'هنوز کاری ثبت نشده است',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'برای ثبت اولین کار روزانه، دکمه + در پایین صفحه را لمس کنید.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('کارهای روزانه'),
            Text(
              _tasks.isEmpty
                  ? 'لیست کارها خالی است'
                  : '$_remainingTasksCount کار باقی‌مانده',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode ? 'تغییر به حالت روشن' : 'تغییر به حالت تاریک',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _tasks.isEmpty
                ? _buildEmptyState(context)
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
                        itemCount: _tasks.length,
                        itemBuilder: (context, index) {
                          final task = _tasks[index];
                          return TaskTile(
                            task: task,
                            onToggle: (value) => _toggleTaskStatus(index, value),
                            onDelete: () => _deleteTask(index),
                            onEdit: () => _openEditTaskScreen(index),
                          );
                        },
                      ),
                    ),
                  ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddTaskScreen,
        icon: const Icon(Icons.add),
        label: const Text('کار جدید'),
      ),
    );
  }
}
