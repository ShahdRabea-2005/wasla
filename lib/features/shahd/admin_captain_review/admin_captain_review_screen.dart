import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/w_button.dart';
import '../../../core/widgets/w_card.dart';
import '../../../core/widgets/w_screen.dart';
import '../../../core/widgets/w_tag.dart';

enum ReviewDecision { approved, needsChanges, rejected }

class AdminCaptainReviewScreen extends StatefulWidget {
  const AdminCaptainReviewScreen({
    super.key,
    this.captainName = 'محمود السيد',
    this.phone = '01112223344',
    this.nationalId = '30512345678189',
    this.vehicleInfo = 'جامبو نص نقل - ٢٠١٨',
    this.onDecision,
  });

  final String captainName;
  final String phone;
  final String nationalId;
  final String vehicleInfo;
  final void Function(ReviewDecision decision, String note)? onDecision;

  @override
  State<AdminCaptainReviewScreen> createState() =>
      _AdminCaptainReviewScreenState();
}

class _AdminCaptainReviewScreenState extends State<AdminCaptainReviewScreen> {
  final _noteCtrl = TextEditingController();
  ReviewDecision? _selected;

  late String _name = widget.captainName;
  late String _phone = widget.phone;
  late String _nationalId = widget.nationalId;
  late String _vehicleInfo = widget.vehicleInfo;

  static const _docs = [
    ('البطاقة الشخصية (وجه وظهر)', true),
    ('رخصة القيادة', true),
    ('رخصة العربية', false),
    ('صور العربية من الخارج', true),
  ];

  @override
  void initState() {
    super.initState();
    _loadFromHive();
  }

  void _loadFromHive() {
    if (!Hive.isBoxOpen('captain_box')) return;
    final box = Hive.box('captain_box');

    final savedDecision = box.get('review_decision') as String?;
    final savedNote = box.get('review_note') as String?;

    setState(() {
      _name = (box.get('name') as String?) ?? widget.captainName;
      _phone = (box.get('phone') as String?) ?? widget.phone;
      _nationalId = (box.get('national_id') as String?) ?? widget.nationalId;
      _vehicleInfo = (box.get('vehicle_info') as String?) ?? widget.vehicleInfo;

      if (savedNote != null) _noteCtrl.text = savedNote;
      if (savedDecision != null) {
        _selected = ReviewDecision.values.firstWhere(
          (e) => e.name == savedDecision,
          orElse: () => ReviewDecision.needsChanges,
        );
      }
    });
  }

  Future<void> _saveToHive(ReviewDecision decision, String note) async {
    if (!Hive.isBoxOpen('captain_box')) return;
    final box = Hive.box('captain_box');
    await box.putAll({
      'review_decision': decision.name,
      'review_note': note,
      'is_verified': decision == ReviewDecision.approved,
    });
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit(ReviewDecision decision) async {
    final note = _noteCtrl.text.trim();
    if (decision != ReviewDecision.approved && note.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتب سبب الرفض أو التعديل أولاً')),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تأكيد قرار المراجعة'),
          content: Text(
            decision == ReviewDecision.approved
                ? 'اعتماد حساب الكابتن وتفعيل التوثيق؟'
                : 'إرسال ملاحظة المراجعة للكابتن؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('إلغاء'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('تأكيد'),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true || !mounted) return;

    await _saveToHive(decision, note);
    if (!mounted) return;

    setState(() => _selected = decision);
    widget.onDecision?.call(decision, note);
  }

  @override
  Widget build(BuildContext context) {
    final isApproved = _selected == ReviewDecision.approved;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: WScreen(
        title: 'مراجعة بيانات الكابتن',
        scroll: false,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(vertical: AppSizes.cardPaddingV),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(_name, style: AppText.section)),
                          isApproved
                              ? const WTag.success(label: 'موثق')
                              : const WTag.warning(label: 'قيد المراجعة'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('الموبايل: $_phone', style: AppText.body),
                      Text('الرقم القومي: $_nationalId', style: AppText.body),
                      Text('العربية: $_vehicleInfo', style: AppText.body),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text('الوثائق المرفوعة', style: AppText.section),
                const SizedBox(height: 8),
                for (final (title, ok) in _docs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: WCard(
                      child: Row(
                        children: [
                          Expanded(child: Text(title, style: AppText.row)),
                          ok
                              ? const WTag.success(label: 'واضحة')
                              : const WTag.warning(label: 'تحتاج فحص'),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: _noteCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'ملاحظات الأدمن / سبب الرفض',
                    filled: true,
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                WButton(
                  label: 'اعتماد الكابتن',
                  onPressed: () => _submit(ReviewDecision.approved),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => _submit(ReviewDecision.needsChanges),
                  child: const Text('طلب تعديل'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red.shade700,
                    side: BorderSide(color: Colors.red.shade700),
                  ),
                  onPressed: () => _submit(ReviewDecision.rejected),
                  child: const Text('رفض الطلب'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
