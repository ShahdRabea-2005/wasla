import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «حسابي» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class AccountScreenContent extends StatelessWidget {
  const AccountScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'user',
      title: 'الشاشة لسه فاضية',
      body: 'بطاقة الاسم والتقييم · قائمة: تعديل البيانات، تقييماتي، كلمة السر، المساعدة · تسجيل خروج بتأكيد',
    );
  }
}
