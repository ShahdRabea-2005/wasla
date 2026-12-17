@echo off
chcp 65001 >nul
setlocal EnableExtensions

REM ============================================================
REM  وصلة — سكربت commits شاشات براء (٣٫١ / ٣٫٢ / ٣٫٣)
REM  ------------------------------------------------------------
REM  سلسلة ٦ commits ذرّية بالترتيب: كل commit تغيير واحد مكتمل
REM  ومستقل بذاته — ولو حصل أي خطأ السكربت بيوقف فورًا قبل ما
REM  يعمل commit ناقص.
REM
REM  التشغيل (من جذر المشروع wasla/ على Windows):
REM      baraa_commits.bat
REM
REM  الافتراضات:
REM    - التشغيل من فوق main نظيف (الشاشات لسه placeholder).
REM    - كل تغييرات براء موجودة في شجرة العمل غير staged.
REM    - الفرع feature/baraa/captain_screens بيتعمل لو مش موجود.
REM    - السكربت بيرفض لو لقى تغييرات بره نطاق براء قبل ما يبدأ.
REM ============================================================

cd /d "%~dp0"

echo.
echo === فحص الوضع الحالي ===

where git >nul 2>nul
if errorlevel 1 (
    echo [خطأ] git مش موجود على الجهاز.
    exit /b 1
)

git rev-parse --is-inside-work-tree >nul 2>nul
if errorlevel 1 (
    echo [خطأ] المجلد ده مش مستودع git.
    exit /b 1
)

git rev-parse --verify feature/baraa/captain_screens >nul 2>nul
if errorlevel 1 (
    echo [معلومة] إنشاء الفرع feature/baraa/captain_screens
    git checkout -b feature/baraa/captain_screens
) else (
    git checkout feature/baraa/captain_screens
)
if errorlevel 1 (
    echo [خطأ] تعذر الانتقال للفرع.
    exit /b 1
)

echo.
echo === التأكد إن التغييرات كلها في نطاق براء بس ===
git status --porcelain > "%TEMP%\baraa_status.txt"
if errorlevel 1 (
    echo [خطأ] تعذر قراءة حالة المستودع.
    exit /b 1
)

set "OUT_OF_SCOPE="
for /f "usebackq tokens=1,*" %%A in ("%TEMP%\baraa_status.txt") do (
    echo %%B| findstr /r /c:"^lib/features/baraa/" /c:"^test/" /c:"^docs/" /c:"^BARAA_README.md" /c:"^baraa_commits.bat" >nul || set "OUT_OF_SCOPE=1"
)
if defined OUT_OF_SCOPE (
    echo [خطأ] في تغييرات بره نطاق براء. شوف git status وثبّتها الأول.
    del "%TEMP%\baraa_status.txt" 2>nul
    exit /b 1
)
del "%TEMP%\baraa_status.txt" 2>nul
echo [تمام] كل التغييرات في النطاق.

REM ============================================================
REM  Commit ١ من ٦ — البنية المشتركة لشاشات براء: مسودة العرض
REM  والشريط السفلي (ملفات أساس مستقلة، مفيش شاشة لسه)
REM ============================================================
echo.
echo === Commit ١ من ٦: المسودة المشتركة والشريط السفلي ===
git add "lib/features/baraa/shared/offer_draft.dart" "lib/features/baraa/widgets/captain_bottom_nav.dart"
if errorlevel 1 ( echo [خطأ] فشل إضافة الملفات المشتركة & exit /b 1 )

git commit -m "بنية شاشات براء: مسودة العرض المشتركة والشريط السفلي" -m "OfferDraft مسودة محلية بتربط الشاشات التلاتة (نفس أسلوب RequestDraft بتاع طاهر لأن الراوتر ما بيدعمش تمرير بيانات)، والشريط السفلي للكابتن نسخة محلية بنص سطر واحد عشان عرض ٣٦٠ — نفس حل علاء لـ WBottomNav المشترك."
if errorlevel 1 ( echo [خطأ] فشل commit الملفات المشتركة & exit /b 1 )
echo [تمام]

REM ============================================================
REM  Commit ٢ من ٦ — شاشة الرئيسية · كابتن (٣٫١)
REM ============================================================
echo.
echo === Commit ٢ من ٦: شاشة الرئيسية للكابتن ===
git add "lib/features/baraa/captain_home/captain_home_screen.dart" "lib/features/baraa/captain_home/widgets/captain_home_content.dart"
if errorlevel 1 ( echo [خطأ] فشل إضافة ملفات الرئيسية & exit /b 1 )

git commit -m "شاشة الرئيسية للكابتن: الترحيب والطلبات المتاحة والاتفاق الحالي" -m "الترحيب باسم الكابتن وعدد الإشعارات غير المقروءة من المستودعات، كارت حالة استقبال الطلبات من حقل online، كارت «تم الاتفاق» لأول رحلة نشطة، وقايمة الطلبات المفتوحة مع زر «قدّم عرض سعرك» اللي بيملا المسودة ويفتح شاشة التقديم."
if errorlevel 1 ( echo [خطأ] فشل commit الرئيسية & exit /b 1 )
echo [تمام]

REM ============================================================
REM  Commit ٣ من ٦ — شاشة تقديم عرض سعر (٣٫٢)
REM ============================================================
echo.
echo === Commit ٣ من ٦: شاشة تقديم عرض سعر ===
git add "lib/features/baraa/submit_offer/submit_offer_screen.dart" "lib/features/baraa/submit_offer/widgets/submit_offer_content.dart"
if errorlevel 1 ( echo [خطأ] فشل إضافة ملفات التقديم & exit /b 1 )

git commit -m "شاشة تقديم عرض السعر: ملخص الطلب وحقل السعر والملاحظة" -m "ملخص الطلب المختار من الرئيسية، حقل سعر رقمي بالجنيه بتحقق عربي بيقبل الأرقام العربية-هندية من الكيبورد العربي، وملاحظة اختيارية للعميل، وزر «مراجعة العرض» بيفتح التأكيد من غير أي حفظ — مع حالة واضحة لو الشاشة اتفتحت من غير طلب مختار."
if errorlevel 1 ( echo [خطأ] فشل commit التقديم & exit /b 1 )
echo [تمام]

REM ============================================================
REM  Commit ٤ من ٦ — شاشة تأكيد إرسال العرض (٣٫٣)
REM ============================================================
echo.
echo === Commit ٤ من ٦: شاشة تأكيد إرسال العرض ===
git add "lib/features/baraa/offer_sent/offer_sent_screen.dart" "lib/features/baraa/offer_sent/widgets/offer_sent_content.dart"
if errorlevel 1 ( echo [خطأ] فشل إضافة ملفات التأكيد & exit /b 1 )

git commit -m "شاشة تأكيد العرض: المراجعة والتعديل والحفظ عبر المستودع" -m "ملخص العرض زي ما الكابتن كتبه والملاحظة بتظهر بس لو مكتوبة، زر «تعديل» بيرجع للتقديم والقيم محفوظة في المسودة، وزر «إرسال» نقطة الحفظ الوحيدة عبر AppRepositories.offers.add بمنع النقر المتكرر ورسالة فشل عربية وبالرجوع لـ«عروضي» بعد النجاح."
if errorlevel 1 ( echo [خطأ] فشل commit التأكيد & exit /b 1 )
echo [تمام]

REM ============================================================
REM  Commit ٥ من ٦ — الاختبارات ومولّد اللقطات
REM ============================================================
echo.
echo === Commit ٥ من ٦: اختبارات التدفق ومولّد اللقطات ===
git add "test/baraa_flow_test.dart" "test/baraa_screenshots.dart"
if errorlevel 1 ( echo [خطأ] فشل إضافة الاختبارات & exit /b 1 )

git commit -m "اختبارات تدفق شاشات براء ومولّد لقطاتها" -m "خمس اختبارات تدفق: تحميل بيانات الرئيسية من المستودعات، تدفق كامل حتى تخزين العرض والتحقق من حقوله، الملاحظة الفاضية مش بتظهر في التأكيد، السعر بأرقام عربية-هندية بيتقبل، وحالة «مفيش طلب مختار» — ومولّد لقطات بيشيل اللقطات التلاتة من التطبيق الفعلي بمقاس ٣٩٠×٨٤٤ بدقة ٣."
if errorlevel 1 ( echo [خطأ] فشل commit الاختبارات & exit /b 1 )
echo [تمام]

REM ============================================================
REM  Commit ٦ من ٦ — التوثيق: README واللقطات والسكربت
REM ============================================================
echo.
echo === Commit ٦ من ٦: التوثيق واللقطات ===
git add "BARAA_README.md" "docs/screenshots/baraa_home.png" "docs/screenshots/baraa_offer_form.png" "docs/screenshots/baraa_offer_sent.png" "baraa_commits.bat"
if errorlevel 1 ( echo [خطأ] فشل إضافة التوثيق & exit /b 1 )

git commit -m "توثيق شاشات براء: README بالعربي ولقطات شاشة للشاشات الثلاثة" -m "BARAA_README.md بوصف كل شاشة وتدفقها والتزامها ببنية المشروع مع لقطات مولّدة فعليًا من التطبيق بنفس مقاس لقطات التيم، وسكربت baraa_commits.bat بيسجل تسلسل الـ commits الذرّية دي."
if errorlevel 1 ( echo [خطأ] فشل commit التوثيق & exit /b 1 )
echo [تمام]

echo.
echo === خلصنا: ٦ commits ذرّية على feature/baraa/captain_screens ===
git log --oneline -6
echo.
echo للنشر: git push -u origin feature/baraa/captain_screens
exit /b 0
