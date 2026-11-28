/// مدل داده برای هر کار در لیست کارهای روزانه
class Task {
  /// شناسه یکتا برای هر کار (ضروری برای Dismissible و ویرایش)
  final String id;

  /// عنوان کار (اجباری)
  final String title;

  /// توضیح کوتاه کار (اختیاری)
  final String description;

  /// وضعیت انجام شدن کار
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    this.description = '',
    this.isDone = false,
  });

  /// ایجاد یک نسخه جدید از کار با تغییر برخی فیلدها (مناسب برای ویرایش و تغییر وضعیت)
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isDone,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isDone: isDone ?? this.isDone,
    );
  }

  /// تبدیل شیء Task به Map برای ذخیره به صورت JSON در SharedPreferences
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isDone': isDone,
    };
  }

  /// ساخت شیء Task از روی Map خوانده‌شده از JSON
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String? ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isDone: json['isDone'] as bool? ?? false,
    );
  }
}
