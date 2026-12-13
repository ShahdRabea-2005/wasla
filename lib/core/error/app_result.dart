/// نتيجة أي عملية بترجع من المستودع أو من شاشة: نجاح بقيمة أو فشل برسالة.
///
/// الهدف إن الشاشة ما تحتاجش try/catch في كل حتة، وتقدر تعرض رسالة عربية
/// مفهومة للمستخدم بدل نص الاستثناء.
///
/// مثال:
/// ```dart
/// final AppResult<void> result = await AppRepositories.requests.add(request);
/// switch (result) {
///   case AppSuccess<void>():
///     setState(() {});
///   case AppFailure<void>(:final String message):
///     // اعرض الرسالة في SnackBar
/// }
/// ```
sealed class AppResult<T> {
  const AppResult();

  bool get isSuccess => this is AppSuccess<T>;
  bool get isFailure => this is AppFailure<T>;

  /// القيمة لو نجحت، وإلا null.
  T? get valueOrNull =>
      this is AppSuccess<T> ? (this as AppSuccess<T>).value : null;

  /// رسالة الخطأ لو فشلت، وإلا null.
  String? get messageOrNull =>
      this is AppFailure<T> ? (this as AppFailure<T>).message : null;
}

/// نجحت العملية، ومعاها النتيجة.
class AppSuccess<T> extends AppResult<T> {
  const AppSuccess(this.value);

  final T value;
}

/// فشلت العملية، ومعاها رسالة للمستخدم.
class AppFailure<T> extends AppResult<T> {
  const AppFailure(this.message, {this.cause});

  final String message;

  /// الاستثناء الأصلي لو موجود — للـ debug بس، مش بيتعرض للمستخدم.
  final Object? cause;
}
