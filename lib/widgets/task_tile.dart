import 'package:flutter/material.dart';

import '../models/task.dart';

/// ویجت مستقل برای نمایش هر آیتم کار در لیست
/// شامل Dismissible برای حذف با کشیدن، Card، ListTile، Checkbox و دکمه ویرایش
class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // رنگ متن کارهای انجام‌شده خاکستری است
    final completedColor = isDark ? Colors.grey.shade500 : Colors.grey.shade600;

    return Dismissible(
      // کلید منحصربه‌فرد برای شناسایی دقیق آیتم هنگام حذف
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: AlignmentDirectional.centerEnd,
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'حذف',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.delete_outline, color: Colors.white),
          ],
        ),
      ),
      child: Card(
        elevation: isDark ? 1 : 2,
        margin: const EdgeInsets.symmetric(vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          onTap: onEdit,
          leading: Checkbox(
            value: task.isDone,
            onChanged: onToggle,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              decoration:
                  task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
              color: task.isDone ? completedColor : colorScheme.onSurface,
            ),
          ),
          subtitle: task.description.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      decoration: task.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: task.isDone
                          ? completedColor
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                )
              : null,
          trailing: IconButton(
            tooltip: 'ویرایش کار',
            icon: Icon(
              Icons.edit_outlined,
              color: colorScheme.primary,
              size: 20,
            ),
            onPressed: onEdit,
          ),
        ),
      ),
    );
  }
}
