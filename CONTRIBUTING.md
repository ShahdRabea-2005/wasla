# طريقة الشغل على Git — وصلة

## كل يوم بتشتغل فيه

```bash
git checkout main
git pull
git checkout -b feature/<اسمك>/<الشاشة>
```

اشتغل، وبعد ما تخلص شاشة:

```bash
git add lib/features/<اسمك>/<الشاشة>
git status          # اتأكد إن مفيش ملف مش بتاعك
git commit -m "شاشة <اسم الشاشة>: <اللي عملته>"
git push -u origin feature/<اسمك>/<الشاشة>
```

وبعدها افتح Pull Request على `main` وابعت لشهد.

## الـ Pull Request

- عنوان قصير بالمصري: `شاشة اختيار الساعة: التقويم واختيار الساعة`.
- في الوصف: أنهي شاشات، وإيه اللي خلص، وإيه اللي لسه ناقص.
- لو الـ PR لسه شغّال عليه، اكتب `Draft` في الأول وبعدين علّم عليه إنه جاهز.
- شهد بتراجع وتدمج. لو فيه تعليق، صلّحه على نفس الفرع — الـ PR بيتحدّث لوحده.

## لو حصل تعارض (conflict)

معظم التعارضات بتحصل في `app_router.dart`. لو حصل:

1. متصلّحهاش لوحدك لو الملف مش بتاعك.
2. `git checkout main && git pull && git checkout -` وبعدين `git rebase main`.
3. لو التعارض في الراوتر أو في `pubspec.yaml`، كلّم شهد وهي هتظبطه.

## حاجات ممنوعة على `main`

- push مباشر.
- تعديل `lib/core/` أو `lib/core/router/app_router.dart` أو `pubspec.yaml` من غير شهد.
- تعديل فولدر حد تاني.
