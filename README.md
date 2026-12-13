# وصلة — مشروع البداية (Flutter، واجهة فقط)

ده الهيكل الجاهز لتطبيق **وصلة**: ٢٧ شاشة من ملف التصميم، كل واحدة في فولدر لوحدها ومعاها
اسم اللي مالكها، والراوتر شغّال، والثيم والألوان وخط Cairo جاهزين، والبيانات وهمية ومحفوظة على
الجهاز في Hive.

**مفيش باك إند. مفيش Firebase. مفيش API.** التطبيق بيفتح ويشتغل من غير إنترنت، وأي بيانات
بتتكتب بتفضل موجودة بعد ما تقفل التطبيق وتفتحه تاني.

المشروع بيفتح ويشتغل من أول commit: كل شاشة ليها route، وبتفتح وبتعرض الهيدر بتاعها وحالة
فاضية، فمفيش حد مستني حد عشان يشوف حاجة على الشاشة.

---

## ١. إنت مالك أنهي شاشات؟

كل واحد في التيم مالك **٣ شاشات ورا بعض**. شغلك كله في الفولدر اللي جنب اسمك وبس.

| مين | فولدره | الشاشات التلاتة | الفرع بتاعه |
|---|---|---|---|
| زياد | `lib/features/ziad/` | ١٫١ الشاشة الافتتاحية · ١٫٢ اختيار نوع الحساب · ١٫٣ تسجيل الدخول | `feature/ziad/<اسم الشاشة>` |
| ضحى | `lib/features/duha/` | ١٫٨ تسجيل مستخدم · ١٫١٠ تسجيل كابتن · ٢٫١ الرئيسية (عميل) | `feature/duha/<اسم الشاشة>` |
| طاهر | `lib/features/taher/` | ٢٫٢ طلب نقل جديد · ٢٫٣ اختيار الموقع على الخريطة · ٢٫٤ اختيار الساعة | `feature/taher/<اسم الشاشة>` |
| مصطفى | `lib/features/mostafa/` | ٢٫٥ عروض الكباتن · ٢٫٦ تأكيد قبول العرض · ٢٫٨ تقييم الكابتن | `feature/mostafa/<اسم الشاشة>` |
| علاء | `lib/features/alaa/` | ٢٫٩ طلباتي · ٢٫١١ مركز الإشعارات · ٢٫١٢ حسابي | `feature/alaa/<اسم الشاشة>` |
| بسنت | `lib/features/basant/` | ٢٫١٣ تعديل البيانات · ٢٫١٤ تقييماتي · ٢٫١٧ تأكيد تسجيل الخروج | `feature/basant/<اسم الشاشة>` |
| براء | `lib/features/baraa/` | ٣٫١ الرئيسية (كابتن) · ٣٫٢ تقديم عرض سعر · ٣٫٣ تأكيد إرسال العرض | `feature/baraa/<اسم الشاشة>` |
| أحمد علاء | `lib/features/ahmed/` | ٣٫٤ عروضي · ٣٫٥ رحلاتي · ٣٫٧ تقييم العميل | `feature/ahmed/<اسم الشاشة>` |
| شهد | `lib/features/shahd/` | ٣٫٨ إشعارات الكابتن · ٣٫٩ حساب الكابتن · ٣٫١٠ بيانات العربية والتوثيق | `feature/shahd/<اسم الشاشة>` |

كل شاشة ليها فولدر لوحدها جوه فولدر المالك، وفيه ملفين:

```
lib/features/ziad/login/
├── login_screen.dart          ← الشاشة نفسها (الهيدر + جسم الشاشة)
└── widgets/
    └── login_content.dart     ← جسم الشاشة، وده اللي إنت هتكتب فيه
```

---

## ٢. الشاشات والـ routes

| # | الشاشة | الفولدر بتاعها | الـ route |
|---|---|---|---|
| ١٫١ | الشاشة الافتتاحية | `lib/features/ziad/splash/` | `/` |
| ١٫٢ | اختيار نوع الحساب | `lib/features/ziad/account_type/` | `/account-type` |
| ١٫٣ | تسجيل الدخول | `lib/features/ziad/login/` | `/login` |
| ١٫٨ | تسجيل مستخدم | `lib/features/duha/client_signup/` | `/client-signup` |
| ١٫١٠ | تسجيل كابتن | `lib/features/duha/captain_signup/` | `/captain-signup` |
| ٢٫١ | الرئيسية (عميل) | `lib/features/duha/client_home/` | `/client/home` |
| ٢٫٢ | طلب نقل جديد | `lib/features/taher/new_request/` | `/client/request` |
| ٢٫٣ | اختيار الموقع على الخريطة | `lib/features/taher/map_picker/` | `/client/map` |
| ٢٫٤ | اختيار الساعة | `lib/features/taher/hour_picker/` | `/client/time` |
| ٢٫٥ | عروض الكباتن | `lib/features/mostafa/captain_offers/` | `/client/offers` |
| ٢٫٦ | تأكيد قبول العرض | `lib/features/mostafa/accept_offer/` | `/client/accept` |
| ٢٫٨ | تقييم الكابتن | `lib/features/mostafa/rate_captain/` | `/client/rate` |
| ٢٫٩ | طلباتي | `lib/features/alaa/my_orders/` | `/client/orders` |
| ٢٫١١ | مركز الإشعارات | `lib/features/alaa/notifications/` | `/client/notifications` |
| ٢٫١٢ | حسابي | `lib/features/alaa/account/` | `/client/account` |
| ٢٫١٣ | تعديل البيانات | `lib/features/basant/edit_profile/` | `/client/edit` |
| ٢٫١٤ | تقييماتي | `lib/features/basant/my_ratings/` | `/client/ratings` |
| ٢٫١٧ | تأكيد تسجيل الخروج | `lib/features/basant/logout_confirm/` | `/client/logout` |
| ٣٫١ | الرئيسية (كابتن) | `lib/features/baraa/captain_home/` | `/captain/home` |
| ٣٫٢ | تقديم عرض سعر | `lib/features/baraa/submit_offer/` | `/captain/offer` |
| ٣٫٣ | تأكيد إرسال العرض | `lib/features/baraa/offer_sent/` | `/captain/offer-sent` |
| ٣٫٤ | عروضي | `lib/features/ahmed/captain_my_offers/` | `/captain/offers` |
| ٣٫٥ | رحلاتي | `lib/features/ahmed/captain_trips/` | `/captain/trips` |
| ٣٫٧ | تقييم العميل | `lib/features/ahmed/rate_client/` | `/captain/rate` |
| ٣٫٨ | إشعارات الكابتن | `lib/features/shahd/captain_notifications/` | `/captain/notifications` |
| ٣٫٩ | حساب الكابتن | `lib/features/shahd/captain_account/` | `/captain/account` |
| ٣٫١٠ | بيانات العربية والتوثيق | `lib/features/shahd/vehicle_docs/` | `/captain/vehicle` |

---

## ٣. قواعد الشغل (٥ قواعد وبس)

1. **متعدلش `lib/core/` خالص.** الثيم والألوان والأزرار والحقول والحالة الفاضية كلها هناك،
   وكل التيم بيستخدمها. لو عدّلتها، هتغيّر شكل شغل الناس كلها. لو محتاج حاجة جديدة أو تعديل
   في widget مشترك، اطلبها من شهد.
2. **`lib/core/router/app_router.dart` بيتعدّل من شهد بس.** الملف ده الوحيد اللي كل الفروع
   بتلمسه، فلو اتنين عدّلوه في نفس الوقت بيحصل تعارض بيوقف الكل. محتاج route جديد أو تنقّل
   مختلف؟ ابعتلها.
3. **`pubspec.yaml` من شهد بس.** لو محتاج مكتبة، كلّمها الأول. إحنا ماشيين على
   `hive` + `hive_flutter` + `path_provider` + `go_router` وبس.
4. **متعدلش `lib/data/`** (الموديلز والمستودعات وصناديق Hive) من غير ما تقول. الشاشات بتقرأ
   وتكتب من هناك، فتغيير شكل البيانات بيكسر شاشات غيرك.
5. **شغلك في فولدرك.** متلمسش فولدر حد تاني، ولا تنسخ ملف من عنده وتعدّله.

قاعدة واحدة زيادة بتحل ٩٠٪ من المشاكل: **قبل ما تعمل commit، اعمل `git status` وشوف إنت
لمست أنهي ملفات. لو فيه ملف مش بتاعك، رجّعه.**

---

## ٤. اسم الفرع بتاعك

الفرع بيبقى فيه اسمك واسم الشاشة:

```bash
git checkout main
git pull
git checkout -b feature/ziad/splash
```

أمثلة: `feature/duha/client_home` · `feature/taher/map_picker` · `feature/shahd/vehicle_docs`

- كل شاشة في فرع لوحدها، أو فرع واحد فيه التلاتة لو خلصتهم مع بعض.
- مفيش push على `main` من غير PR.
- اسم الـ commit قصير وبالمصري: `شاشة الافتتاحية: الشعار وشريط التحميل`.

---

## ٥. إزاي تشغّل المشروع

محتاج Flutter 3.x (Dart 3.3 أو أحدث).

```bash
flutter pub get
flutter run
```

الاختبارات:

```bash
flutter analyze
flutter test
```

`flutter test` بيفتح الـ٢٧ شاشة كلها ويتأكد إن مفيش شاشة بتكسر، وبيختبر التخزين المحلي
(الزرع أول مرة، والحفظ بعد ما التطبيق يقفل)، وبيفتح كل شاشة على عرض ٣٦٠ ويتأكد إن مفيش حاجة
خارجة برة الشاشة.

لو ظهرتلك تحذيرات `info` عن `package:flutter/material.dart` إنه deprecated، دي من نسخة
Flutter الجديدة اللي على جهازك ومش أخطاء في الكود. سيبها زي ما هي.

---

## ٦. شكل الفولدرات

```
lib/
├── main.dart                  ← بيفتح التخزين المحلي وبعدين يشغّل التطبيق
├── app.dart                   ← MaterialApp: عربي، RTL، الثيم، الراوتر
├── core/
│   ├── constants/             ← نصوص وأرقام ثابتة (اسم التطبيق، الشعار، الأدوار)
│   ├── error/                 ← AppResult: نجاح أو فشل برسالة عربية
│   ├── nav/                   ← AppNav: كل التنقّل من مكان واحد
│   ├── router/                ← app_routes.dart + app_router.dart (شهد بس)
│   ├── theme/                 ← app_colors · app_typography · app_sizes · app_theme
│   ├── utils/                 ← أرقام عربية
│   └── widgets/               ← WScreen · WAppBar · WButton · WField · WEmptyState · WCard ...
├── data/
│   ├── local/                 ← صناديق Hive والزرع أول مرة
│   ├── models/                ← الطلب، العرض، الرحلة، المستخدم، الكابتن، التقييم، الإشعار
│   ├── mock/                  ← البيانات الوهمية
│   └── repositories/          ← اللي الشاشات بتقرأ وتكتب منه
└── features/
    ├── ziad/                  ← ٣ شاشات
    │   ├── splash/
    │   ├── account_type/
    │   └── login/
    ├── duha/
    ├── taher/
    ├── mostafa/
    ├── alaa/
    ├── basant/
    ├── baraa/
    ├── ahmed/
    └── shahd/
```

---

## ٧. أول ١٠ دقايق في شاشتك

1. افتح فولدرك، وشوف `lib/features/<اسمك>/<الشاشة>/widgets/<الشاشة>_content.dart`.
   ده جسم الشاشة، وفيه `WEmptyState`. امسحه وابدأ تحط واجهتك مكانه.
2. الهيدر جاهز: `WScreen` بيعمل خلفية الشاشة والهامش وزرار الرجوع والعنوان.
   لو مش عايزه، استخدم `Scaffold` عادي.
3. استخدم اللي في `core/widgets` بدل ما تعمل من الأول:
   `WAppBar` (الهيدر) · `WButton` (أزرار) · `WField` (حقول) · `WEmptyState` (حالة فاضية) ·
   `WCard` (كروت) · `WTag` · `WStars` · `WSheet` (الأوراق اللي بتطلع من تحت) ·
   `WBottomNav` (الشريط السفلي).
4. ممنوع تكتب كود لون أو مقاس خط بالإيد:
   الألوان من `AppColors` · الخطوط من `AppText` · المقاسات من `AppSizes`.
5. التنقّل: `AppNav.push(context, AppRoutes.clientOffers)`.
6. البيانات: `AppRepositories` — بتقرأ في `initState` وبتنادي `setState` بعد أي كتابة:

```dart
@override
void initState() {
  super.initState();
  _offers = AppRepositories.offers.forRequest('r1');
}

Future<void> _accept(Offer offer) async {
  AppRepositories.offers.update(
    offer.copyWith(status: OfferStatus.accepted),
  );
  setState(() => _offers = AppRepositories.offers.forRequest('r1'));
}
```

مفيش Cubit ومفيش GetX ومفيش Provider. `setState` وبس، عشان كلنا نعرف نقرا كود بعض.

---

## ٨. تشيك ليست قبل ما تفتح PR

- [ ] `flutter analyze` مفيش فيه `error` ولا `warning` (الـ `info` بتاعة الـ deprecation مش مشكلة).
- [ ] `flutter test` كل الاختبارات عدّت.
- [ ] الشاشات التلاتة بتفتح من الـ route بتاعها وبتشتغل من غير كراش.
- [ ] جرّبت على موبايل حقيقي أو محاكي بعرض ٣٦٠ (مش بس الشاشة الكبيرة).
- [ ] مفيش لون أو مقاس مكتوب بالإيد، كله من `AppColors` / `AppText` / `AppSizes`.
- [ ] `git status` مفيهوش ولا ملف من `lib/core/` ولا `pubspec.yaml` ولا `lib/data/`.
- [ ] اسم الفرع صح: `feature/<اسمك>/<الشاشة>`.
- [ ] مفيش `print` ولا كود متعلّق بالـ debug سايبه.
- [ ] كتبت في وصف الـ PR: عملت إيه، وأنهي شاشات، وإيه اللي لسه ناقص.

---

## ٩. البيانات (Hive)

البيانات كلها على الجهاز في صناديق: `session` (مين داخل) · `profiles` (بيانات العميل والكابتن) ·
`requests` · `offers` · `trips` · `notifications` · `ratings` · `meta`.

أول مرة التطبيق يفتح بيزرع بيانات وهمية مرة واحدة، وبعد كده مبيلمسهاش تاني — أي تعديل إنت
عملته بيفضل موجود. عايز ترجّع البيانات الوهمية من الأول؟ امسح بيانات التطبيق من إعدادات
الموبايل (أو امسح التطبيق وثبّته تاني).

كل ده في `lib/data/local/`، والشاشات بتتعامل مع `AppRepositories` ومش مع Hive على طول.
