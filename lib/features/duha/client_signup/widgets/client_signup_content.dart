import 'package:flutter/material.dart';
import 'package:wasla/features/duha/captain_signup/widgets/captain_signup_content.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';

class ClientSignupContent extends StatefulWidget {
  const ClientSignupContent({
    super.key,
    this.onBack,
    this.onSubmit,
  });

  final VoidCallback? onBack;
  final ValueChanged<CaptainSignupDraft>? onSubmit;

  @override
  State<ClientSignupContent> createState() => _ClientSignupContentState();
}

class _ClientSignupContentState extends State<ClientSignupContent> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _email = TextEditingController();

  String? _nameErr, _phoneErr, _addressErr, _emailErr;

  @override
  void dispose() {
    for (final c in [_name, _phone, _address, _email]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    final address = _address.text.trim();
    final email = _email.text.trim();

    setState(() {
      _nameErr = name.length < 3 ? 'اكتب الاسم بالكامل' : null;
      _phoneErr = !RegExp(r'^(010|011|012|015)\d{8}$').hasMatch(phone)
          ? 'رقم موبايل غير صحيح'
          : null;
      _addressErr = address.length < 4 ? 'اكتب العنوان' : null;
      _emailErr = !email.contains('@') || !email.contains('.')
          ? 'إيميل غير صحيح'
          : null;
    });

    if (_nameErr != null ||
        _phoneErr != null ||
        _addressErr != null ||
        _emailErr != null) {
      return;
    }

    widget.onSubmit?.call(
      CaptainSignupDraft(
        name: name,
        phone: phone,
        address: address,
        email: email,
        nationalId: '',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.cardPaddingH),
        children: [
          Row(
            children: [
              Expanded(child: Text('تسجيل مستخدم', style: AppText.screenTitle)),
              IconButton(
                onPressed:
                    widget.onBack ?? () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.chevron_right, color: AppColors.navy),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _ClientField(
              label: 'الاسم',
              hint: 'الاسم بالكامل',
              controller: _name,
              error: _nameErr),
          _ClientField(
              label: 'رقم الموبايل',
              hint: '01012345678',
              controller: _phone,
              error: _phoneErr,
              type: TextInputType.phone),
          _ClientField(
              label: 'العنوان',
              hint: 'العنوان مكتوب',
              controller: _address,
              error: _addressErr),
          _ClientField(
              label: 'الإيميل',
              hint: 'name@mail.com',
              controller: _email,
              error: _emailErr,
              type: TextInputType.emailAddress),
          const SizedBox(height: 8),
          WButton(label: 'إنشاء حساب', onPressed: _submit),
        ],
      ),
    );
  }
}

class _ClientField extends StatelessWidget {
  const _ClientField({
    required this.label,
    required this.hint,
    required this.controller,
    this.error,
    this.type = TextInputType.text,
  });

  final String label, hint;
  final TextEditingController controller;
  final String? error;
  final TextInputType type;

  @override
  Widget build(BuildContext context) {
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
              errorText: error,
              filled: true,
              fillColor: AppColors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.cardRadius),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
