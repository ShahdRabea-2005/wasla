import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wasla/features/shahd/captain_account/widgets/captain_ratings_screen.dart';
import 'package:wasla/features/shahd/vehicle_docs/vehicle_docs_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/w_screen.dart';
import 'edit_captain_profile_screen.dart';
import 'widgets/captain_account_content.dart';

class CaptainAccountScreen extends StatefulWidget {
  const CaptainAccountScreen({super.key});

  @override
  State<CaptainAccountScreen> createState() => _CaptainAccountScreenState();
}

class _CaptainAccountScreenState extends State<CaptainAccountScreen> {
  CaptainProfileData _profile = const CaptainProfileData(
    name: 'محمود السيد',
    phone: '01112223344',
    address: 'الحي السابع، مدينة السادات',
    email: 'mahmoud@mail.com',
  );

  @override
  void initState() {
    super.initState();
    _loadSavedProfile();
  }

  void _loadSavedProfile() {
    if (!Hive.isBoxOpen('captain_box')) return;
    final box = Hive.box('captain_box');
    setState(() {
      _profile = CaptainProfileData(
        name: (box.get('name') as String?) ?? _profile.name,
        phone: (box.get('phone') as String?) ?? _profile.phone,
        address: (box.get('address') as String?) ?? _profile.address,
        email: (box.get('email') as String?) ?? _profile.email,
      );
    });
  }

  Future<void> _openEditProfile() async {
    final updated = await Navigator.of(context).push<CaptainProfileData>(
      MaterialPageRoute(
        builder: (_) => EditCaptainProfileScreen(initial: _profile),
      ),
    );

    if (updated == null || !mounted) return;

    setState(() => _profile = updated);

    if (Hive.isBoxOpen('captain_box')) {
      final box = Hive.box('captain_box');
      await box.putAll({
        'name': updated.name,
        'phone': updated.phone,
        'address': updated.address,
        'email': updated.email,
      });
    }
  }

  void _openVehicleDocs() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const VehicleDocsScreen()),
    );
  }

  void _openRatings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CaptainRatingsScreen()),
    );
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تسجيل الخروج'),
          content: const Text('متأكد إنك عاوز تخرج من حساب الكابتن؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('إلغاء'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('خروج'),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true || !mounted) return;

    if (Hive.isBoxOpen('captain_box')) {
      final box = Hive.box('captain_box');
      await box.delete('is_logged_in');
      await box.delete('token');
    }

    if (!mounted) return;

    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: WScreen(
        title: 'حسابي',
        scroll: false,
        child: CaptainAccountContent(
          name: _profile.name,
          phone: _profile.phone,
          onOpenVehicleDocs: _openVehicleDocs,
          onEditProfile: _openEditProfile,
          onOpenRatings: _openRatings,
          onLogout: _handleLogout,
        ),
      ),
      bottomNavigationBar: _CaptainBottomNavBar(
        currentIndex: 3,
        onSelect: (index) {
          // اربطيها بـ GoRouter أو Switch tab حسب مسارات المشروع
          // 0: الرئيسية, 1: عروضي, 2: رحلاتي, 3: حسابي
        },
      ),
    );
  }
}

class _CaptainBottomNavBar extends StatelessWidget {
  const _CaptainBottomNavBar({
    required this.currentIndex,
    this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int>? onSelect;

  static const _items = [
    ('الرئيسية', Icons.home_outlined, Icons.home),
    ('عروضي', Icons.payments_outlined, Icons.payments),
    ('رحلاتي', Icons.local_shipping_outlined, Icons.local_shipping),
    ('حسابي', Icons.person_outline, Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: AppColors.hair),
          boxShadow: const [
            BoxShadow(
              color: Color(0x140F2942),
              blurRadius: 12,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: List.generate(_items.length, (index) {
                final (label, icon, activeIcon) = _items[index];
                final active = index == currentIndex;

                return Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                    onTap: () => onSelect?.call(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: active ? AppColors.sky : Colors.transparent,
                        borderRadius:
                            BorderRadius.circular(AppSizes.cardRadius),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            active ? activeIcon : icon,
                            size: 22,
                            color: active ? AppColors.navy : AppColors.muted,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.hint.copyWith(
                              color: active ? AppColors.navy : AppColors.muted,
                              fontWeight:
                                  active ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
