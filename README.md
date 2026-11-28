# اپلیکیشن مدیریت کارهای روزانه (Flutter To-Do App)

یک اپلیکیشن ساده، مدرن و فارسی برای مدیریت کارهای روزانه که با **Flutter** و **Dart** به عنوان تمرین درس برنامه‌نویسی موبایل پیاده‌سازی شده است.

---

## امکانات برنامه

### امکانات اصلی
- نمایش لیست کارها با `ListView.builder`
- نمایش عنوان، توضیح کوتاه و `Checkbox` واقعی برای هر کار
- خط‌خوردگی (`TextDecoration.lineThrough`) و تغییر رنگ به خاکستری برای کارهای انجام‌شده
- نمایش تعداد کارهای باقی‌مانده در `AppBar`
- نمایش حالت خالی (Empty State) در زمان نبودن هیچ کار
- افزودن کار جدید با `FloatingActionButton` در صفحه جداگانه
- فرم با `Form`، `GlobalKey<FormState>` و `TextFormField` همراه با اعتبارسنجی عنوان
- بازگرداندن اطلاعات کار جدید با `Navigator.pop` و به‌روزرسانی لیست با `setState`
- حذف کار با کشیدن به کنار (`Dismissible`) همراه با `SnackBar` و دکمه **بازگردانی (Undo)**
- طراحی مبتنی بر `Card` و `ListTile` با پشتیبانی کامل از زبان فارسی و **راست‌چین (RTL)**
- استفاده از فونت فارسی **Vazirmatn** و رنگ‌بندی با `ThemeData`

### امکانات امتیازی
- **ذخیره‌سازی ماندگار:** ذخیره خودکار کارها به صورت JSON با `shared_preferences`
- **ویرایش کار:** امکان لمس کار یا دکمه ویرایش برای تغییر عنوان و توضیحات با اعتبارسنجی
- **حالت تاریک (Dark Mode):** امکان جابه‌جایی بین تم روشن و تاریک با حفظ انتخاب کاربر

---

## تکنولوژی‌ها و پکیج‌های استفاده‌شده

- **Flutter & Dart** (مدیریت وضعیت با `StatefulWidget` و `setState`)
- `flutter_localizations` — پشتیبانی از زبان فارسی و راست‌چین (RTL)
- `shared_preferences` — ذخیره دائمی لیست کارها و تنظیم تم تاریک
- `google_fonts` — استفاده از فونت فارسی Vazirmatn

---

## ساختار پوشه‌های پروژه

```text
lib/
├── main.dart                  # نقطه ورود برنامه، تنظیمات RTL و تم
├── models/
│   └── task.dart              # کلاس مدل داده Task با toJson و fromJson
├── services/
│   └── storage_service.dart   # سرویس ذخیره و بازیابی با SharedPreferences
├── theme/
│   └── app_theme.dart         # تعریف ThemeData برای حالت روشن و تاریک
├── screens/
│   ├── home_screen.dart       # صفحه اصلی لیست کارها
│   └── add_task_screen.dart   # صفحه افزودن و ویرایش کار
└── widgets/
    └── task_tile.dart         # ویجت مستقل هر آیتم کار (Dismissible + Card + ListTile)
```

---

## روش نصب و اجرا

1. ابتدا مطمئن شوید Flutter SDK روی سیستم شما نصب است.
2. در پوشه پروژه دستورات زیر را اجرا کنید:

```bash
# در صورت نبود پوشه‌های پلتفرم (android/ios/web)، یک‌بار اجرا کنید:
flutter create .

# پاک‌سازی و دریافت پکیج‌ها:
flutter clean
flutter pub get

# بررسی نبود خطای کد:
flutter analyze

# اجرای برنامه روی شبیه‌ساز یا دستگاه:
flutter run
```

---

## اسکرین‌شات‌های برنامه

| حالت روشن (Light Mode) | حالت تاریک (Dark Mode) |
| :---: | :---: |
| ![صفحه اصلی در حالت روشن](screenshots/home_light.png) | ![صفحه اصلی در حالت تاریک](screenshots/home_dark.png) |
