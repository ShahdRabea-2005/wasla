
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';

class EditProfileScreenContent extends StatefulWidget {
  const EditProfileScreenContent({super.key});

  @override
  State<EditProfileScreenContent> createState() =>
      _EditProfileScreenContentState();
}

class _EditProfileScreenContentState
    extends State<EditProfileScreenContent> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController(
    text: 'عبدالله ربيع',
  );

  final _phoneController = TextEditingController(
    text: '01012345678',
  );

  final _addressController = TextEditingController(
    text: 'الحي الثالث، شارع ٤، مدينة السادات',
  );

  final _emailController = TextEditingController(
    text: 'abdullah@gmail.com',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'تم التحقق من البيانات بنجاح',
            style: AppText.body,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.pagePadding,
          vertical: 16,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildField(
                label: 'الاسم',
                controller: _nameController,
                icon: Icons.person_outline,
                hint: 'اكتب الاسم بالكامل',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'من فضلك أدخل الاسم';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              _buildField(
                label: 'رقم الموبايل',
                controller: _phoneController,
                icon: Icons.phone_iphone,
                hint: 'أدخل رقم الموبايل',
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'من فضلك أدخل رقم الموبايل';
                  }
                  if (!RegExp(r'^[0-9]{11}$').hasMatch(value.trim())) {
                    return 'رقم الموبايل يجب أن يتكون من 11 رقمًا';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 5),

              const Text(
                'يمكن تغيير رقم الموبايل مرة واحدة فقط.',
                style: AppText.hint,
              ),

              const SizedBox(height: 16),

              _buildField(
                label: 'العنوان',
                controller: _addressController,
                icon: Icons.location_on_outlined,
                hint: 'أدخل عنوانك',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'من فضلك أدخل العنوان';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              _buildField(
                label: 'الإيميل',
                controller: _emailController,
                icon: Icons.mail_outline,
                hint: 'example@email.com',
                keyboardType: TextInputType.emailAddress,
                textDirection: TextDirection.ltr,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'من فضلك أدخل الإيميل';
                  }
                  if (!RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(value.trim())) {
                    return 'الإيميل غير صحيح';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 28),

              SizedBox(
                height: AppSizes.buttonPrimary,
                child: ElevatedButton(
                  onPressed: _saveData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppSizes.r14,
                      ),
                    ),
                  ),
                  child: const Text(
                    'حفظ',
                    style: AppText.button,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextDirection textDirection = TextDirection.rtl,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppText.label,
        ),

        const SizedBox(height: 7),

        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textDirection: textDirection,
          textAlign: textDirection == TextDirection.rtl
              ? TextAlign.right
              : TextAlign.left,
          style: AppText.field,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppText.hint,
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            suffixIcon: Icon(
              icon,
              color: AppColors.muted,
              size: AppSizes.iconGrid,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppSizes.fieldRadius,
              ),
              borderSide: const BorderSide(
                color: AppColors.border,
                width: AppSizes.fieldBorder,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppSizes.fieldRadius,
              ),
              borderSide: const BorderSide(
                color: AppColors.border,
                width: AppSizes.fieldBorder,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppSizes.fieldRadius,
              ),
              borderSide: const BorderSide(
                color: AppColors.sky,
                width: AppSizes.fieldBorder,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
