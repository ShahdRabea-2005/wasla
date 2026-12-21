import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/w_button.dart';
import '../../../core/widgets/w_screen.dart';

class CaptainProfileData {
  const CaptainProfileData({
    required this.name,
    required this.phone,
    this.address = 'الحي السابع، مدينة السادات',
    this.email = 'mahmoud@mail.com',
  });

  final String name;
  final String phone;
  final String address;
  final String email;
}

class EditCaptainProfileScreen extends StatefulWidget {
  const EditCaptainProfileScreen({super.key, required this.initial});

  final CaptainProfileData initial;

  @override
  State<EditCaptainProfileScreen> createState() =>
      _EditCaptainProfileScreenState();
}

class _EditCaptainProfileScreenState extends State<EditCaptainProfileScreen> {
  late final _name = TextEditingController(text: widget.initial.name);
  late final _phone = TextEditingController(text: widget.initial.phone);
  late final _address = TextEditingController(text: widget.initial.address);
  late final _email = TextEditingController(text: widget.initial.email);

  @override
  void dispose() {
    for (final c in [_name, _phone, _address, _email]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    Navigator.pop(
      context,
      CaptainProfileData(
        name: name.isEmpty ? widget.initial.name : name,
        phone: phone.isEmpty ? widget.initial.phone : phone,
        address: _address.text.trim(),
        email: _email.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WScreen(
      title: 'تعديل البيانات',
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSizes.cardPaddingV),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Field('الاسم', _name, Icons.person_outline),
              _Field('رقم الموبايل', _phone, Icons.phone_outlined,
                  TextInputType.phone),
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline,
                        size: 14, color: AppColors.muted),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text('هل تغيير الرقم محتاج كود تحقق؟ قرار مفتوح.',
                          style: AppText.hint),
                    ),
                  ],
                ),
              ),
              _Field('العنوان', _address, Icons.location_on_outlined),
              _Field('الإيميل', _email, Icons.mail_outline,
                  TextInputType.emailAddress),
              const SizedBox(height: 12),
              WButton(label: 'حفظ', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field(this.label, this.controller, this.icon,
      [this.type = TextInputType.text]);

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType type;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      borderSide: const BorderSide(color: AppColors.hair),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.label),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: type,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.white,
              prefixIcon: Icon(icon, color: AppColors.muted, size: 20),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              border: border,
              enabledBorder: border,
              focusedBorder: border.copyWith(
                  borderSide: const BorderSide(color: AppColors.navy)),
            ),
          ),
        ],
      ),
    );
  }
}
