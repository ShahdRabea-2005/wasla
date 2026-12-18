import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_field.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../data/models/captain.dart';
import '../../../../data/models/app_user.dart';
import '../../../../data/repositories/app_repositories.dart';

/// جسم شاشة «تسجيل الدخول»: تعليمات قصيرة + حقل موبايل + حقل كلمة سر مع
/// إظهار/إخفاء + «نسيت كلمة السر؟» + زر «دخول» + إنشاء حساب جديد.
///
/// كل التحقق محلي زي ما المشروع محدد (مفيش باك إند): الرقم ١١ رقم، وكلمة
/// السر مش فاضية. الدخول بيستخدم `AppRepositories.auth` — لو فيه بروفايل
/// عميل محفوظ بيبدا الجلسة ويروح للرئيسية (عميل)، ولو مفيش بيتحاول مع
/// الكابتن. مفيش أي Authentication حقيقي: المستودع بي قبل أي رقم وكلمة سر
/// مش فاضيين لو الحساب موجود على الجهاز.
class LoginScreenContent extends StatefulWidget {
  const LoginScreenContent({super.key});

  @override
  State<LoginScreenContent> createState() => _LoginScreenContentState();
}

class _LoginScreenContentState extends State<LoginScreenContent> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscure = true;
  bool _busy = false;

  /// رسالة خطأ تحت الحقل اللي غلط، أو رسالة عامة تحت الزر.
  String? _phoneError;
  String? _passwordError;
  String? _generalError;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// تحقق محلي: الرقم ١١ رقم، وكلمة السر ٦ أحرف على الأقل.
  /// بيرجع true لو كله تمام ومسح أي خطأ قديم.
  bool _validate() {
    setState(() {
      _phoneError = null;
      _passwordError = null;
      _generalError = null;
    });

    final String phone = _phoneController.text.trim();
    final String password = _passwordController.text;

    bool ok = true;
    if (phone.isEmpty) {
      _phoneError = 'من فضلك اكتب رقم الموبايل';
      ok = false;
    } else if (!RegExp(r'^[0-9]{11}$').hasMatch(phone)) {
      _phoneError = 'رقم الموبايل ١١ رقم بالظبط';
      ok = false;
    }
    if (password.isEmpty) {
      _passwordError = 'من فضلك اكتب كلمة السر';
      ok = false;
    } else if (password.length < 6) {
      _passwordError = 'كلمة السر ٦ حروف على الأقل';
      ok = false;
    }
    if (!ok) {
      setState(() {});
    }
    return ok;
  }

  Future<void> _signIn() async {
    if (!_validate() || _busy) return;

    setState(() {
      _busy = true;
      _generalError = null;
    });
    try {
      final String phone = _phoneController.text.trim();
      final String password = _passwordController.text;

      // عميل الأول: لو فيه بروفايل عميل محفوظ على الجهاز، الدخول بيه.
      final AppUser? client = await AppRepositories.auth.signInClient(
        phone: phone,
        password: password,
      );
      if (client != null) {
        if (!mounted) return;
        AppNav.reset(context, AppRoutes.clientHome);
        return;
      }

      // لو مفيش بروفايل عميل، بيتحاول مع الكابتن (نفس الطريقة المحلية).
      final Captain? captain = await AppRepositories.auth.signInCaptain(
        phone: phone,
        password: password,
      );
      if (captain != null) {
        if (!mounted) return;
        AppNav.reset(context, AppRoutes.captainHome);
        return;
      }

      // مفيش حساب محفوظ على الجهاز بالبيانات دي.
      setState(() {
        _generalError =
            'مفيش حساب بالبيانات دي على الجهاز — اعمل حساب جديد الأول';
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _forgotPassword() {
    // مفيش تدفق استرجاع كلمة السر في نطاق الواجهة بس (مفيش باك إند ولا
    // route له) — بنعرض رسالة إنه هيتم التواصل، من غير إضافة route جديد.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'هنتواصل معاك على رقم الموبايل لتأكيد استرجاع كلمة السر',
        ),
      ),
    );
  }

  void _createAccount() {
    AppNav.push(context, AppRoutes.accountType);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const SizedBox(height: 4),
        const Text(
          'اكتب رقم الموبايل وكلمة السر بتاعة حسابك عشان تدخل',
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        WField(
          label: 'رقم الموبايل',
          hint: '01xxxxxxxxx',
          icon: 'phone',
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          errorText: _phoneError,
          onChanged: (String value) {
            if (_phoneError != null) {
              setState(() => _phoneError = null);
            }
          },
        ),
        const SizedBox(height: 14),
        WField(
          label: 'كلمة السر',
          hint: '••••••',
          icon: 'lock',
          controller: _passwordController,
          obscure: _obscure,
          errorText: _passwordError,
          onChanged: (String value) {
            if (_passwordError != null) {
              setState(() => _passwordError = null);
            }
          },
          trailing: IconButton(
            onPressed: () => setState(() => _obscure = !_obscure),
            icon: WaslaIcon(
              'eye',
              size: 20,
              color: _obscure ? AppColors.muted : AppColors.sky,
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: _forgotPassword,
            child: Text(
              'نسيت كلمة السر؟',
              style: AppText.rowSoft.copyWith(
                color: AppColors.sky,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.sky,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        WButton(
          label: _busy ? 'جارِ الدخول…' : 'دخول',
          onPressed: _busy ? null : _signIn,
        ),
        if (_generalError != null) ...<Widget>[
          const SizedBox(height: 12),
          Text(
            _generalError!,
            textAlign: TextAlign.center,
            style: AppText.tag.copyWith(color: AppColors.error),
          ),
        ],
        const SizedBox(height: 24),
        Center(
          child: TextButton(
            onPressed: _createAccount,
            child: Text.rich(
              TextSpan(
                text: 'معندكش حساب؟ ',
                style: AppText.body,
                children: <TextSpan>[
                  TextSpan(
                    text: 'اعمل حساب جديد',
                    style: AppText.rowSoft.copyWith(
                      color: AppColors.sky,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.sky,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
