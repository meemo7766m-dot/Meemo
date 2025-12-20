# 🚦 نظام أورنيك 8 الرقمي - دليل التثبيت والتشغيل

## نظام إدارة حوادث المرور السودانية

---

## المتطلبات الأساسية

### للتطبيق الويب (React)
- **Node.js**: النسخة 16.0 أو أحدث
- **npm** أو **yarn**
- متصفح حديث يدعم HTML5 و Service Worker

### لتطبيق Flutter
- **Flutter SDK**: النسخة 3.0 أو أحدث
- **Dart SDK**: يأتي مع Flutter
- **Android Studio** (للأندرويد) أو **Xcode** (للـ iOS)

---

## خطوات التثبيت

### 1️⃣ تثبيت تطبيق الويب (React)

```bash
# انتقل إلى مجلد المشروع
cd "c:\Users\may\Desktop\New folder"

# ثبّت المتطلبات
npm install

# أو إذا كنت تستخدم yarn
yarn install
```

### 2️⃣ تشغيل تطبيق الويب

```bash
# شغّل سيرفر التطوير
npm run dev

# أو
yarn dev
```

ستظهر رسالة تحتوي على العنوان (عادة http://localhost:5173)

### 3️⃣ تجميع تطبيق الويب للإنتاج

```bash
npm run build
npm run preview
```

---

## تثبيت وتشغيل تطبيق Flutter

### الخطوة 1: التحقق من التثبيت

```bash
flutter --version
flutter doctor
```

تأكد من عدم وجود أخطاء حمراء.

### الخطوة 2: الحصول على المتطلبات

```bash
# انتقل إلى مجلد المشروع
cd lib

# ثبّت المتطلبات
flutter pub get
```

### الخطوة 3: تشغيل التطبيق

#### على هاتف أندرويد:
```bash
# شغّل المحاكي أولاً أو وصّل الهاتف
flutter devices  # للتحقق من الأجهزة المتاحة

# ثم شغّل التطبيق
flutter run
```

#### على محاكي iOS:
```bash
flutter run -d ios
```

#### لبناء ملف APK (أندرويد):
```bash
flutter build apk --release
```

---

## هيكل المشروع

```
.
├── lib/                          # كود Dart (Flutter)
│   ├── main.dart                 # نقطة الدخول الرئيسية
│   ├── screens/                  # شاشات التطبيق
│   │   ├── login_screen.dart
│   │   ├── home_screen.dart
│   │   ├── new_incident_screen.dart
│   │   ├── incidents_list_screen.dart
│   │   └── ...
│   ├── models/                   # نماذج البيانات
│   │   └── incident_model.dart
│   ├── services/                 # الخدمات
│   │   ├── app_state.dart
│   │   ├── location_service.dart
│   │   ├── pdf_service.dart
│   │   └── ...
│   ├── database/                 # قاعدة البيانات
│   │   └── database_service.dart
│   ├── widgets/                  # المكونات المخصصة
│   │   ├── incident_card.dart
│   │   └── custom_text_field.dart
│   └── utils/                    # الأدوات والثوابت
│       ├── constants.dart
│       └── validators.dart
├── components/                   # مكونات React
│   ├── Dashboard.tsx
│   └── IncidentForm.tsx
├── services/                     # خدمات React
│   ├── storage.ts
│   ├── pdfGenerator.ts
│   ├── supabase.ts
│   └── userStorage.ts
├── App.tsx                       # التطبيق الرئيسي
├── index.tsx                     # نقطة دخول React
├── types.ts                      # أنواع TypeScript
├── constants.tsx                 # الثوابت
├── pubspec.yaml                  # متطلبات Flutter
├── package.json                  # متطلبات Node.js
└── vite.config.ts                # إعدادات Vite
```

---

## البيانات الافتراضية

### حسابات تسجيل الدخول (React)

عند فتح التطبيق الويب، يمكنك اختيار أحد الأدوار:
- **شرطي مرور** - لتسجيل الحوادث
- **مشرف مرور** - للمراجعة والاعتماد
- **محقق حوادث** - للتحقيقات

### حسابات Flutter

يمكنك التسجيل بأي بيانات في شاشة تسجيل الدخول. سيتم حفظها محلياً.

---

## الميزات الرئيسية

### تطبيق الويب (React)
✅ تسجيل الحوادث الميدانية  
✅ عرض ولوحة تحكم الحوادث  
✅ توليد ملفات PDF رسمية  
✅ البحث والتصفية المتقدمة  
✅ دعم العمل بدون إنترنت (Offline-First)  
✅ واجهة عربية كاملة  

### تطبيق Flutter
✅ تطبيق محمول متكامل  
✅ الحصول على الموقع تلقائياً (GPS)  
✅ التقاط الصور من الكاميرا  
✅ تخزين محلي آمن (SQLite)  
✅ توليد تقارير PDF  
✅ مزامنة مع السحابة (Supabase)  

---

## استكشاف الأخطاء

### خطأ: لا يمكن العثور على المتطلبات
```bash
# احذف node_modules و package-lock.json
rm -rf node_modules package-lock.json

# أعد التثبيت
npm install
```

### خطأ في Flutter
```bash
# قم بتنظيف المشروع
flutter clean

# احصل على المتطلبات مجدداً
flutter pub get

# شغّل الأمر مجدداً
flutter run
```

### مشكلة في قاعدة البيانات
تم حفظ البيانات محلياً في:
- **React**: localStorage
- **Flutter**: SQLite database في `/data/data/app.traffic_incidents.db`

---

## ملاحظات مهمة

1. **الموقع (GPS)**: يحتاج إلى إذن من المستخدم
2. **الكاميرا**: يحتاج إلى إذن من المستخدم (Flutter)
3. **الإنترنت**: التطبيق يعمل بدونه (Offline-First)
4. **النسخ الاحتياطية**: يمكنك تصدير البيانات من التطبيق

---

## التطوير والاختبار

### تشغيل اختبارات Flutter
```bash
flutter test
```

### فحص الأخطاء في TypeScript
```bash
# إذا كنت تستخدم tsc
npx tsc --noEmit
```

---

## المزيد من المساعدة

- **Flutter**: https://flutter.dev/docs
- **React**: https://react.dev
- **Dart**: https://dart.dev/guides
- **TypeScript**: https://www.typescriptlang.org/docs

---

## الترخيص والملكية

نظام أورنيك (8) - جمهورية السودان  
وزارة الداخلية - شرطة المرور

---

**تم آخر تحديث**: ديسمبر 2024  
**الإصدار**: 1.0.0
