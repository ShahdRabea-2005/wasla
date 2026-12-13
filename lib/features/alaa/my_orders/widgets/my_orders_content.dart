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
import '../../../../data/models/transport_request.dart';
import '../../../../data/repositories/app_repositories.dart';

/// جسم شاشة «طلباتي»: تبويب الحالية / السابقة + كروت الطلبات + زر طلب نقل جديد.
///
/// البيانات بتقرأ من [AppRepositories.requests] في `initState` (زي ما الـ README
/// بيحدد)، والتبويب المختار حالة محلية بالـ `setState`. مفيش وصول لـ Hive على طول.
class MyOrdersScreenContent extends StatefulWidget {
  const MyOrdersScreenContent({super.key});

  @override
  State<MyOrdersScreenContent> createState() => _MyOrdersScreenContentState();
}

class _MyOrdersScreenContentState extends State<MyOrdersScreenContent> {
  /// الطلبات اللي لسه شغالة (مفتوح / مؤكد / جاري) — نفس حالات الطلب النشط
  /// اللي المستودع نفسه بيستخدمها في `RequestsRepository.active`.
  List<TransportRequest> _current = <TransportRequest>[];

  /// الطلبات اللي خلصت أو اتلغت.
  List<TransportRequest> _previous = <TransportRequest>[];

  bool _showCurrent = true;

  @override
  void initState() {
    super.initState();
    final List<TransportRequest> mine = AppRepositories.requests.mine();
    _current = mine.where(_isCurrent).toList(growable: false);
    _previous =
        mine.where((TransportRequest request) => !_isCurrent(request)).toList(
              growable: false,
            );
  }

  /// الحالية = الطلبات اللي لسه ماشية. نفس تعريف المستودع للطلب النشط،
  /// فمفيش افتراض عن أسماء الحالات من برة.
  static bool _isCurrent(TransportRequest request) {
    return request.status == RequestStatus.open ||
        request.status == RequestStatus.confirmed ||
        request.status == RequestStatus.inProgress;
  }

  void _newRequest() {
    AppNav.push(context, AppRoutes.clientRequest);
  }

  void _selectTab(bool current) {
    if (_showCurrent == current) return;
    setState(() => _showCurrent = current);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildTabs(),
        const SizedBox(height: 16),
        WButton(
          label: 'طلب نقل جديد',
          icon: 'plus',
          onPressed: _newRequest,
        ),
        const SizedBox(height: 16),
        if (_showCurrent)
          _current.isEmpty
              ? _buildEmpty(
                  title: 'مفيش طلبات حالية',
                  body: 'اطلب نقل عفشك وهتلاقي عروض الكباتن هنا.',
                )
              : _buildList(_current)
        else
          _previous.isEmpty
              ? _buildEmpty(
                  title: 'مفيش طلبات سابقة',
                  body: 'الطلبات اللي خلصت أو اتلغت هتظهر هنا.',
                )
              : _buildList(_previous),
      ],
    );
  }

  /// التبويبات: حاوية sand وفيها حبتين، المختار أبيض بحد.
  Widget _buildTabs() {
    return Container(
      height: AppSizes.buttonSmall,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(AppSizes.pill),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _buildTab(label: 'الحالية', selected: _showCurrent),
          ),
          Expanded(
            child: _buildTab(label: 'السابقة', selected: !_showCurrent),
          ),
        ],
      ),
    );
  }

  Widget _buildTab({required String label, required bool selected}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _selectTab(selected),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.pill),
          border: selected ? Border.all(color: AppColors.border) : null,
        ),
        child: Text(
          label,
          style: AppText.row.copyWith(
            color: selected ? AppColors.navy : AppColors.muted,
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<TransportRequest> requests) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (int i = 0; i < requests.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 12),
          _buildOrderCard(requests[i]),
        ],
      ],
    );
  }

  Widget _buildEmpty({required String title, required String body}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: WEmptyState(icon: 'list', title: title, body: body),
    );
  }

  Widget _buildOrderCard(TransportRequest request) {
    return WCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              _buildStatusTag(request.status),
              const Spacer(),
              Text(
                '${request.kind.label} · ${request.vehicle.label}',
                style: AppText.tag.copyWith(color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildPlaceRow(icon: 'pin', text: request.pickup.text),
          const SizedBox(height: 6),
          _buildPlaceRow(icon: 'flag', text: request.dropoff.text),
          const SizedBox(height: 10),
          Container(height: 1, color: AppColors.hair),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              const WaslaIcon('clock', size: 14, color: AppColors.muted),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${shortDate(request.when)} · ${clock(request.when)}',
                  style: AppText.body,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  _offersLabel(request.offersCount),
                  style: AppText.tag,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// وسم الحالة بألوان الدليل: جاري سماوي، مكتمل أخضر، ملغي أحمر على خلفية محايدة.
  WTag _buildStatusTag(RequestStatus status) {
    switch (status) {
      case RequestStatus.open:
        return const WTag.warning(label: 'مفتوح');
      case RequestStatus.confirmed:
        return const WTag(label: 'مؤكد');
      case RequestStatus.inProgress:
        return const WTag(
          label: 'جاري',
          color: AppColors.sky,
          background: AppColors.sky100,
        );
      case RequestStatus.completed:
        return const WTag.success(label: 'مكتمل');
      case RequestStatus.cancelled:
        return const WTag(
          label: 'ملغي',
          color: AppColors.error,
          background: AppColors.sand,
        );
    }
  }

  Widget _buildPlaceRow({required String icon, required String text}) {
    return Row(
      children: <Widget>[
        WaslaIcon(icon, size: 16, color: AppColors.sky),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppText.rowSoft,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  String _offersLabel(int count) {
    if (count == 0) return 'مفيش عروض لسه';
    if (count == 1) return 'عرض واحد';
    return '${ar(count)} عروض';
  }
}
