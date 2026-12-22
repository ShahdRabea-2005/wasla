import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wasla/core/theme/app_colors.dart';
import 'package:wasla/core/theme/app_sizes.dart';
import 'package:wasla/core/theme/app_typography.dart';
import 'package:wasla/core/widgets/w_screen.dart';

class ClientOrderItem {
  const ClientOrderItem({
    required this.statusLabel,
    required this.timeLabel,
    required this.pickup,
    required this.dropoff,
    required this.isCurrent,
  });

  final String statusLabel;
  final String timeLabel;
  final String pickup;
  final String dropoff;
  final bool isCurrent;
}

class ClientOrdersScreen extends StatefulWidget {
  const ClientOrdersScreen({
    super.key,
    this.initialTab = 0, // 0 = الحالية, 1 = السابقة
    this.onBack,
    this.onOrderTap,
  });

  final int initialTab;
  final VoidCallback? onBack;
  final ValueChanged<ClientOrderItem>? onOrderTap;

  @override
  State<ClientOrdersScreen> createState() => _ClientOrdersScreenState();
}

class _ClientOrdersScreenState extends State<ClientOrdersScreen> {
  late int _tabIndex = widget.initialTab.clamp(0, 1);

  @override
  void didUpdateWidget(covariant ClientOrdersScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialTab != widget.initialTab) {
      _tabIndex = widget.initialTab.clamp(0, 1);
    }
  }

  List<ClientOrderItem> _currentOrders(Box? box) {
    final pickup = (box?.get('pickup_address') as String?) ??
        'مدينة السادات - الحي الثالث';
    final dropoff = (box?.get('dropoff_address') as String?) ??
        'مدينة السادات - المنطقة الصناعية';
    final time =
        (box?.get('current_order_time') as String?) ?? 'النهاردة ٢:٠٠ م';

    return [
      ClientOrderItem(
        statusLabel: 'حالي',
        timeLabel: time,
        pickup: pickup,
        dropoff: dropoff,
        isCurrent: true,
      ),
    ];
  }

  List<ClientOrderItem> _pastOrders(Box? box) {
    final saved = box?.get('past_orders');
    if (saved is List && saved.isNotEmpty) {
      return saved.whereType().map((m) {
        return ClientOrderItem(
          statusLabel: (m['status'] as String?) ?? 'تم التسليم',
          timeLabel: (m['time'] as String?) ?? '',
          pickup: (m['pickup'] as String?) ?? '',
          dropoff: (m['dropoff'] as String?) ?? '',
          isCurrent: false,
        );
      }).toList();
    }

    return const [
      ClientOrderItem(
        statusLabel: 'تم التسليم',
        timeLabel: 'الأحد ١٣ ديسمبر ١١:٠٠ ص',
        pickup: 'مدينة السادات - الحي الأول',
        dropoff: 'مدينة السادات - الحي الرابع',
        isCurrent: false,
      ),
      ClientOrderItem(
        statusLabel: 'تم التسليم',
        timeLabel: 'الأربعاء ٢ ديسمبر ٩:٣٠ ص',
        pickup: 'مدينة السادات - المنطقة الأولى',
        dropoff: 'منوف',
        isCurrent: false,
      ),
    ];
  }

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.isBoxOpen('client_box') ? Hive.box('client_box') : null;
    final items = _tabIndex == 0 ? _currentOrders(box) : _pastOrders(box);

    return Scaffold(
      body: WScreen(
        title: 'طلباتي',
        scroll: false,
        showBack: false,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.cardPaddingH,
              12,
              AppSizes.cardPaddingH,
              20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('طلباتي', style: AppText.screenTitle),
                    ),
                    Material(
                      color: AppColors.white,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _handleBack,
                        child: const SizedBox(
                          width: 42,
                          height: 42,
                          child: Icon(
                            Icons.chevron_right,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _TabPill(
                        label: 'الحالية',
                        selected: _tabIndex == 0,
                        onTap: () => setState(() => _tabIndex = 0),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _TabPill(
                        label: 'السابقة',
                        selected: _tabIndex == 1,
                        onTap: () => setState(() => _tabIndex = 1),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _OrderCard(
                        item: item,
                        onTap: widget.onOrderTap == null
                            ? null
                            : () => widget.onOrderTap!(item),
                      );
                    },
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

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFE6F6FC) : AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? AppColors.sky : AppColors.hair,
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Text(
            label,
            style: AppText.section.copyWith(
              color: AppColors.navy,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.item, this.onTap});

  final ClientOrderItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final badgeBg =
        item.isCurrent ? const Color(0xFFE6F6FC) : const Color(0xFFE4F6EC);
    final badgeFg = item.isCurrent ? AppColors.navy : const Color(0xFF157347);

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.hair),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x120B192C),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (!item.isCurrent) ...[
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: badgeFg,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                  ],
                                  Text(
                                    item.statusLabel,
                                    style: AppText.hint.copyWith(
                                      color: badgeFg,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Text(item.timeLabel, style: AppText.hint),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _OrderRouteRow(
                          text: item.pickup,
                          hollowDot: true,
                          showLine: true,
                        ),
                        _OrderRouteRow(
                          text: item.dropoff,
                          hollowDot: false,
                          showLine: false,
                        ),
                      ],
                    ),
                  ),
                ),
                if (item.isCurrent)
                  Container(
                    width: 6,
                    height: 148,
                    color: AppColors.sky,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderRouteRow extends StatelessWidget {
  const _OrderRouteRow({
    required this.text,
    required this.hollowDot,
    required this.showLine,
  });

  final String text;
  final bool hollowDot;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(text, style: AppText.label)),
        const SizedBox(width: 10),
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hollowDot ? AppColors.white : AppColors.sky,
                border: Border.all(
                  color: hollowDot ? AppColors.navy : AppColors.sky,
                  width: 2.2,
                ),
              ),
            ),
            if (showLine)
              Container(
                width: 2,
                height: 22,
                color: AppColors.hair,
              ),
          ],
        ),
      ],
    );
  }
}
