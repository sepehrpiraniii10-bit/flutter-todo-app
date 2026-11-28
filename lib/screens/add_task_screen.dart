import 'package:flutter/material.dart';

import '../models/task.dart';

/// صفحه افزودن کار جدید یا ویرایش کار موجود
class AddTaskScreen extends StatefulWidget {
  /// اگر این مقدار null باشد، صفحه در حالت افزودن کار جدید باز می‌شود؛
  /// در غیر این صورت، فرم با اطلاعات کار قبلی برای ویرایش پر می‌شود.
  final Task? existingTask;

  const AddTaskScreen({super.key, this.existingTask});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  bool get _isEditing => widget.existingTask != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingTask?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existingTask?.description ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// اعتبارسنجی فرم و بازگرداندن اطلاعات کار به صفحه اصلی با Navigator.pop
  void _saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    final Task resultTask;
    if (_isEditing) {
      resultTask = widget.existingTask!.copyWith(
        title: title,
        description: description,
      );
    } else {
      resultTask = Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        description: description,
      );
    }

    Navigator.pop(context, resultTask);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'ویرایش کار' : 'افزودن کار جدید'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _isEditing
                          ? 'اطلاعات کار را ویرایش کرده و ذخیره کنید.'
                          : 'عنوان و توضیح کوتاه کار جدید خود را وارد کنید.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 20),

                    // فیلد عنوان کار (اجباری)
                    TextFormField(
                      controller: _titleController,
                      autofocus: !_isEditing,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'عنوان کار *',
                        hintText: 'مثلاً: مطالعه جزوه Flutter',
                        prefixIcon: Icon(Icons.task_alt_outlined),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'لطفاً عنوان کار را وارد کنید';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // فیلد توضیحات کار (اختیاری)
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 4,
                      minLines: 3,
                      textInputAction: TextInputAction.newline,
                      decoration: const InputDecoration(
                        labelText: 'توضیحات (اختیاری)',
                        hintText: 'جزئیات یا یادداشت کوتاه درباره این کار...',
                        alignLabelWithHint: true,
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(bottom: 48),
                          child: Icon(Icons.notes_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // دکمه ذخیره
                    FilledButton.icon(
                      onPressed: _saveTask,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: Icon(_isEditing ? Icons.check : Icons.add),
                      label: Text(
                        _isEditing ? 'ذخیره تغییرات' : 'افزودن کار',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
