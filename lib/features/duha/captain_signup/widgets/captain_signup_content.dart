import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';

class CaptainSignupDraft {
  const CaptainSignupDraft({
    required this.name,
    required this.phone,
    required this.address,
    required this.email,
    required this.nationalId,
  });

  final String name;
  final String phone;
  final String address;
  final String email;
  final String nationalId;
}

class CaptainSignupContent extends StatefulWidget {
  const CaptainSignupContent({
    super.key,
    this.onBack,
    this.onSubmit,
  });

  final VoidCallback? onBack;
  final ValueChanged<CaptainSignupDraft>? onSubmit;

  @override
  State<CaptainSignupContent> createState() => _CaptainSignupContentState();
}

class _CaptainSignupContentState extends State<CaptainSignupContent>
    with SingleTickerProviderStateMixin {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _email = TextEditingController();
  final _nationalId = TextEditingController();

  late final _shakeCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 360),
  );

  bool _checked = false;
  String? _nameErr, _phoneErr, _addressErr, _emailErr, _nidErr;

  @override
  void dispose() {
    _shakeCtrl.dispose();
    for (final c in [_name, _phone, _address, _email, _nationalId]) {
      c.dispose();
    }
    super.dispose();
  }

  void _validate() {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    final address = _address.text.trim();
    final email = _email.text.trim();
    final nid = _nationalId.text.trim();

    _nameErr = name.length < 3 ? 'اكتب الاسم بالكامل' : null;
    _phoneErr = !RegExp(r'^(010|011|012|015)\d{8}$').hasMatch(phone)
        ? 'رقم موبايل غير صحيح'
        : null;
    _addressErr = address.length < 4 ? 'اكتب العنوان' : null;
    _emailErr =
        !email.contains('@') || !email.contains('.') ? 'إيميل غير صحيح' : null;
    _nidErr =
        !RegExp(r'^\d{14}$').hasMatch(nid) ? 'الرقم القومي لازم ١٤ رقم' : null;
  }

  void _submit() {
    setState(() {
      _checked = true;
      _validate();
    });

    if (_nameErr != null ||
        _phoneErr != null ||
        _addressErr != null ||
        _emailErr != null ||
        _nidErr != null) {
      _shakeCtrl.forward(from: 0);
      return;
    }

    widget.onSubmit?.call(
      CaptainSignupDraft(
        name: _name.text.trim(),
        phone: _phone.text.trim(),
        address: _address.text.trim(),
        email: _email.text.trim(),
        nationalId: _nationalId.text.trim(),
      ),
    );
  }

  void _back() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AnimatedBuilder(
        animation: _shakeCtrl,
        builder: (context, child) {
          final dx = math.sin(_shakeCtrl.value * math.pi * 6) *
              (1 - _shakeCtrl.value) *
              8;
          return Transform.translate(offset: Offset(dx, 0), child: child);
        },
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.cardPaddingH),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('تسجيل كابتن', style: AppText.screenTitle),
                ),
                IconButton(
                  onPressed: _back,
                  icon: const Icon(Icons.chevron_right, color: AppColors.navy),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text('البيانات الأساسية', style: AppText.section),
            const SizedBox(height: 10),
            _Field(
              label: 'الاسم',
              hint: 'الاسم بالكامل',
              controller: _name,
              error: _checked ? _nameErr : null,
              icon: Icons.person_outline,
            ),
            _Field(
              label: 'رقم الموبايل',
              hint: '01012345678',
              controller: _phone,
              error: _checked ? _phoneErr : null,
              icon: Icons.phone_outlined,
              type: TextInputType.phone,
            ),
            _Field(
              label: 'العنوان',
              hint: 'العنوان مكتوب',
              controller: _address,
              error: _checked ? _addressErr : null,
              icon: Icons.location_on_outlined,
            ),
            _Field(
              label: 'الإيميل',
              hint: 'name@mail.com',
              controller: _email,
              error: _checked ? _emailErr : null,
              icon: Icons.mail_outline,
              type: TextInputType.emailAddress,
            ),
            const Divider(height: 24, color: AppColors.hair),
            Text('بيانات التوثيق (إلزامية)', style: AppText.section),
            const SizedBox(height: 4),
            Text(
              'بتتراجع من الإدارة ومش بتظهر لأي عميل.',
              style: AppText.hint,
            ),
            const SizedBox(height: 12),
            _Field(
              label: 'الرقم القومي',
              hint: '١٤ رقم',
              controller: _nationalId,
              error: _checked ? _nidErr : null,
              icon: Icons.badge_outlined,
              type: TextInputType.number,
            ),
            const SizedBox(height: 8),
            WButton(label: 'إرسال للمراجعة', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,
    this.error,
    this.type = TextInputType.text,
  });

  final String label, hint;
  final TextEditingController controller;
  final IconData icon;
  final String? error;
  final TextInputType type;

  @override
  Widget build(BuildContext context) {
    final borderColor = error != null ? Colors.red.shade700 : AppColors.hair;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: AppText.label),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: type,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon, color: AppColors.muted),
              filled: true,
              fillColor: AppColors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                borderSide: BorderSide(color: borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                borderSide: BorderSide(color: borderColor, width: 1.5),
              ),
            ),
          ),
          if (error != null) ...[
            const SizedBox(height: 4),
            Text(
              error!,
              style: AppText.hint.copyWith(color: Colors.red.shade700),
            ),
          ],
        ],
      ),
    );
  }
}
