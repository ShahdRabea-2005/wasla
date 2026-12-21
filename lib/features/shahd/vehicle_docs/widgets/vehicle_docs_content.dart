import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';

class VehicleDocsContent extends StatefulWidget {
  const VehicleDocsContent({
    super.key,
    this.initialModel = 'جامبو ٢٠١٨',
    this.nationalIdMasked = '٣٠٥••••••••١٨٩',
  });

  final String initialModel;
  final String nationalIdMasked;

  @override
  State<VehicleDocsContent> createState() => _VehicleDocsContentState();
}

class _VehicleDocsContentState extends State<VehicleDocsContent> {
  final ImagePicker _picker = ImagePicker();
  late final TextEditingController _modelController;

  Uint8List? _selectedImageBytes;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _modelController = TextEditingController(text: widget.initialModel);
  }

  @override
  void dispose() {
    _modelController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    Navigator.of(context).pop();
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 80,
      );
      if (file == null) return;

      final bytes = await file.readAsBytes();
      if (!mounted) return;

      setState(() {
        _selectedImageBytes = bytes;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تعذر فتح الكاميرا أو المعرض، تأكدي من الصلاحيات'),
        ),
      );
    }
  }

  void _showImageSourceSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppSizes.sheetRadius)),
      ),
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.pagePadding),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('اختيار صورة لوحة المركبة', style: AppText.section),
                  const SizedBox(height: 12),
                  ListTile(
                    leading: const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.navy,
                    ),
                    title: Text('تصوير اللوحة بالكاميرا', style: AppText.row),
                    onTap: () => _pickImage(ImageSource.camera),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.photo_library_outlined,
                      color: AppColors.navy,
                    ),
                    title: Text('اختيار صورة من التليفون', style: AppText.row),
                    onTap: () => _pickImage(ImageSource.gallery),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _submitForReview() async {
    setState(() => _isSubmitting = true);

    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;

    setState(() => _isSubmitting = false);

    showDialog<void>(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('تم إرسال الطلب', style: AppText.section),
            content: Text(
              'جاري مراجعة الصورة من الأدمن للتأكد من صحتها',
              style: AppText.body,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('حسناً'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 16),
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSizes.cardPaddingH),
                  decoration: BoxDecoration(
                    color: AppColors.warnBg,
                    borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                    border: Border.all(color: AppColors.warnBorder),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.navy700,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('التعديل بيرجع للإدارة', style: AppText.label),
                            const SizedBox(height: 4),
                            Text(
                              'أي تغيير في العربية أو بيانات التوثيق بيتراجع قبل ما يشتغل',
                              style: AppText.hint,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text('موديل المركبة', style: AppText.label),
                const SizedBox(height: 8),
                WCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.local_shipping_outlined,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _modelController,
                          style: AppText.field,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text('الرقم القومي', style: AppText.label),
                const SizedBox(height: 8),
                WCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.badge_outlined,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.nationalIdMasked,
                          style: AppText.rowSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'مخفي، لتغييره تواصل مع الدعم',
                  style: AppText.hint,
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: _showImageSourceSheet,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.sky100,
                      borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: _selectedImageBytes != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(AppSizes.r16),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.memory(
                                  _selectedImageBytes!,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  bottom: 8,
                                  left: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.navy,
                                      borderRadius:
                                          BorderRadius.circular(AppSizes.pill),
                                    ),
                                    child: Text(
                                      'تغيير الصورة',
                                      style: AppText.hint
                                          .copyWith(color: AppColors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.camera_alt_outlined,
                                size: 32,
                                color: AppColors.muted,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'استبدال صورة لوحة المركبة',
                                style: AppText.row,
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SizedBox(
              width: double.infinity,
              child: WButton(
                label: _isSubmitting
                    ? 'جاري الإرسال...'
                    : 'إرسال التعديل للمراجعة',
                onPressed: _isSubmitting ? () {} : _submitForReview,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
