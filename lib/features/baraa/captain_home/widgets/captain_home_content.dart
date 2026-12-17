import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../core/widgets/w_tag.dart';
import '../../../../data/models/captain.dart';
import '../../../../data/models/transport_request.dart';
import '../../../../data/models/trip.dart';
import '../../../../data/repositories/app_repositories.dart';
import '../../shared/offer_draft.dart';

/// جسم شاشة «الرئيسية · كابتن»: الترحيب وعدد الإشعارات، حالة استقبال
/// الطلبات، كارت «تم الاتفاق»، وقايمة الطلبات المتاحة مع زر تقديم عرض.
///
/// كل البيانات بتتقري من `AppRepositories` في `initState` (زي ما الـ README
/// بيحدد) والحالة كلها بـ `setState` بس — بدون Cubit أو Provider أو GetX.
class CaptainHomeScreenContent extends StatefulWidget {
  const CaptainHomeScreenContent({super.key});

  @override
  State<CaptainHomeScreenContent> createState() =>
      _CaptainHomeScreenContentState();
}

class _CaptainHomeScreenContentState extends State<CaptainHomeScreenContent> {
  Captain? _captain;
  int _unreadNotifications = 0;
  Trip? _agreedTrip;
  List<TransportRequest> _requests = const <TransportRequest>[];

  /// رسالة عربية لو قراية البيانات المحلية فشلت (بدون تفاصيل تقنية).
  String? _readError;

  @override
  void initState() {
    super.initState();
    _read();
  }

  /// قراية واحدة لكل بيانات الشاشة من المستودعات الموجودة. المستودعات
  /// متزامنة فوق Hive فبيتم القراية قبل أول build — نفس نمط شاشات المشروع.
  void _read() {
    try {
      final Captain? captain = AppRepositories.auth.captainProfile;
      final int unread = AppRepositories.notifications.unreadCount;
      final List<Trip> activeTrips = AppRepositories.trips.active();
      final Trip? agreedTrip = activeTrips.isEmpty ? null : activeTrips.first;
      final List<TransportRequest> requests = AppRepositories.requests.open();
      if (!mounted) return;
      setState(() {
        _captain = captain;
        _unreadNotifications = unread;
        _agreedTrip = agreedTrip;
        _requests = requests;
        _readError = null;
      });
    } catch (error) {
      debugPrint('تعذر قراءة بيانات الرئيسية: $error');
      if (!mounted) return;
      setState(() {
        _readError = 'تعذر تحميل البيانات، جرّب تاني.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_readError != null) {
      return _ReadErrorView(message: _readError!, onRetry: _read);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _WelcomeHeader(
          name: _captain?.name,
          unread: _unreadNotifications,
          onBellTap: () => AppNav.push(context, AppRoutes.captainNotifications),
        ),
        const SizedBox(height: 14),
        _AvailabilityCard(online: _captain?.online ?? false),
        const SizedBox(height: 14),
        if (_agreedTrip != null) ...<Widget>[
          _AgreementCard(trip: _agreedTrip!),
          const SizedBox(height: 14),
        ],
        _RequestsSection(
          requests: _requests,
          onOffer: _openSubmitOffer,
        ),
      ],
    );
  }

  /// فتح شاشة تقديم عرض لطلب محدد: بنكتب الطلب في المسودة المشتركة
  /// ([OfferDraft]) وبعدين بنفتح ٣٫٢ بالـ route الجاهز — الراوتر الحالي ما
  /// بيدعمش تمرير بيانات في الـ route، ودي نفس آلية `RequestDraft` اللي
  /// شاشات طاهر ماشية عليها.
  void _openSubmitOffer(TransportRequest request) {
    OfferDraft.instance.setRequest(request);
    AppNav.push(context, AppRoutes.captainOffer);
  }
}

/// حالة خطأ قراية البيانات المحلية مع زر إعادة المحاولة.
class _ReadErrorView extends StatelessWidget {
  const _ReadErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        const SizedBox(height: 24),
        WEmptyState(icon: 'alert', title: 'حصلت مشكلة', body: message),
        const SizedBox(height: 16),
        WButton(label: 'إعادة المحاولة', icon: 'fwd', onPressed: onRetry),
      ],
    );
  }
}

/// الترحيب باسم الكابتن + زرار الإشعارات مع عدد غير المقروء.
class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({
    required this.name,
    required this.unread,
    required this.onBellTap,
  });

  final String? name;
  final int unread;
  final VoidCallback onBellTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                name == null || name!.isEmpty
                    ? 'أهلًا يا كابتن'
                    : 'أهلًا يا كابتن، $name',
                style: AppText.hero,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                unread > 0
                    ? '${ar(unread)} ${_notificationsWord(unread)}'
                    : 'مفيش إشعارات جديدة',
                style: AppText.body,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        _BellButton(unread: unread, onTap: onBellTap),
      ],
    );
  }

  /// صياغة عربية سليمة للعدد: إشعار / إشعارين / إشعارات.
  String _notificationsWord(int count) {
    if (count == 1) return 'إشعار جديد';
    if (count == 2) return 'إشعارين جداد';
    return 'إشعارات جديدة';
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({required this.unread, required this.onTap});

  final int unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.minTouch,
      height: AppSizes.minTouch,
      child: Material(
        color: AppColors.white,
        shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                const WaslaIcon('bell', size: 20, color: AppColors.navy),
                if (unread > 0)
                  Positioned(
                    top: -2,
                    left: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(AppSizes.pill),
                      ),
                      child: Text(
                        ar(unread),
                        style: AppText.hint.copyWith(color: AppColors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// حالة استقبال الطلبات من حقل `online` بتاع الكابتن في البيانات المحلية.
/// عرض بس — مفيش Toggle لأن مفيش عملية تغيير الحالة في الـ repository.
class _AvailabilityCard extends StatelessWidget {
  const _AvailabilityCard({required this.online});

  final bool online;

  @override
  Widget build(BuildContext context) {
    return WCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardPaddingH,
        vertical: 14,
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.sky100,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: WaslaIcon(
                online ? 'check' : 'clock',
                size: 20,
                color: online ? AppColors.sky : AppColors.muted,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              online
                  ? 'متاح لاستقبال الطلبات: الطلبات القريبة بتظهرلك'
                  : 'مش متاح دلوقتي، أول ما ترجع متاح الطلبات القريبة هتظهرلك',
              style: AppText.rowSoft,
            ),
          ),
        ],
      ),
    );
  }
}

/// كارت «تم الاتفاق»: أول رحلة نشطة من `trips.active()` (لو موجودة).
class _AgreementCard extends StatelessWidget {
  const _AgreementCard({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    return WCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardPaddingH,
        vertical: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const Row(
            children: <Widget>[
              Expanded(child: Text('تم الاتفاق', style: AppText.section)),
              WTag.success(label: 'مؤكدة', icon: 'check'),
            ],
          ),
          const SizedBox(height: 12),
          _InfoRow(icon: 'clock', text: _whenText),
          const SizedBox(height: 8),
          _InfoRow(icon: 'pin', text: trip.from),
          const SizedBox(height: 8),
          _InfoRow(icon: 'flag', text: trip.to),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              const Expanded(child: SizedBox.shrink()),
              Text(egp(trip.price), style: AppText.sheetPrice),
            ],
          ),
        ],
      ),
    );
  }

  /// «النهاردة ٩:٠٠ ص» / «بكرة ٩:٠٠ ص» / «١٢ ديسمبر ٩:٠٠ ص».
  String get _whenText => formatWhen(trip.when);
}

/// صف معلومة صغير بأيقونة ونص — بنستخدمه في كروت الرئيسية.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        WaslaIcon(icon, size: 18, color: AppColors.muted),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, style: AppText.rowSoft),
        ),
      ],
    );
  }
}

/// قسم الطلبات المتاحة: عنوان + قايمة كروت أو حالة فاضية.
class _RequestsSection extends StatelessWidget {
  const _RequestsSection({required this.requests, required this.onOffer});

  final List<TransportRequest> requests;
  final ValueChanged<TransportRequest> onOffer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const Text('الطلبات المتاحة', style: AppText.section),
        const SizedBox(height: 10),
        if (requests.isEmpty)
          const WEmptyState(
            icon: 'list',
            title: 'مفيش طلبات متاحة دلوقتي',
            body: 'أول ما يبقى في طلب قريب منك هيظهر هنا.',
          )
        else
          for (int i = 0; i < requests.length; i++) ...<Widget>[
            _RequestCard(
              request: requests[i],
              onOffer: () => onOffer(requests[i]),
            ),
            if (i != requests.length - 1) const SizedBox(height: 12),
          ],
      ],
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.request, required this.onOffer});

  final TransportRequest request;
  final VoidCallback onOffer;

  @override
  Widget build(BuildContext context) {
    return WCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardPaddingH,
        vertical: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  formatWhen(request.when),
                  style: AppText.row,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              WTag(
                label: request.kind.label,
                background: request.kind == RequestKind.now
                    ? AppColors.sky100
                    : AppColors.sand,
                color: request.kind == RequestKind.now
                    ? AppColors.navy
                    : AppColors.navy700,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _InfoRow(icon: 'pin', text: request.pickup.text),
          const SizedBox(height: 8),
          _InfoRow(icon: 'flag', text: request.dropoff.text),
          if (request.note != null && request.note!.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            _InfoRow(icon: 'box', text: request.note!),
          ],
          const SizedBox(height: 12),
          _VehicleChip(label: request.vehicle.label),
          const SizedBox(height: 12),
          WButton(
            label: 'قدّم عرض سعرك',
            size: WButtonSize.small,
            onPressed: onOffer,
          ),
        ],
      ),
    );
  }
}

/// شريحة نوع المركبة — نفس فكرة شريحة المركبة في شاشة طلب جديد.
class _VehicleChip extends StatelessWidget {
  const _VehicleChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Container(
        height: AppSizes.buttonTiny,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.sand,
          borderRadius: BorderRadius.circular(AppSizes.pill),
        ),
        child: Text(label, maxLines: 1, style: AppText.tag),
      ),
    );
  }
}

/// تنسيق الميعاد بنفس صياغة التصميم: النهاردة / بكرة / تاريخ قصير + الساعة.
String formatWhen(DateTime when) {
  final DateTime now = DateTime.now();
  final DateTime today = DateTime(now.year, now.month, now.day);
  final DateTime day = DateTime(when.year, when.month, when.day);
  final String time = clock(when);
  if (day == today) return 'النهاردة $time';
  if (day == today.add(const Duration(days: 1))) return 'بكرة $time';
  return '${shortDate(when)} $time';
}
