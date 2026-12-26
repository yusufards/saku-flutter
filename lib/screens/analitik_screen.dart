import 'package:flutter/material.dart';
import '../models/saku_models.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';

class AnalitikScreen extends StatefulWidget {
  final SakuStore store;
  final VoidCallback onViewHistory;
  final void Function(String message) onToast;

  const AnalitikScreen({
    super.key,
    required this.store,
    required this.onViewHistory,
    required this.onToast,
  });

  @override
  State<AnalitikScreen> createState() => _AnalitikScreenState();
}

class _AnalitikScreenState extends State<AnalitikScreen> {
  static const _periods = ['HARI', 'MINGGU', 'BULAN', 'TAHUN'];
  String _selectedPeriod = 'BULAN';
  int _activeBarIdx = 12;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final data = kAnalyticsData[_selectedPeriod]!;
    final safeIdx = _activeBarIdx.clamp(0, data.bars.length - 1);
    final activeValue = (_selectedPeriod == 'BULAN' && safeIdx == 12)
        ? 1540000
        : (data.bars[safeIdx] * data.multiplier).round();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 104),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.only(top: topPad, bottom: 44),
            decoration: const BoxDecoration(
              gradient: SakuColors.headerCompactGradient,
            ),
            child: Column(
              children: [
                SakuTopBar(
                  avatarInitials: widget.store.avatarInitials,
                  accountLabel: widget.store.account,
                  onMenuTap: () => widget.store.setNavIndex(0),
                  onAccountTap: () {
                    widget.store.toggleAccount();
                    widget.onToast('Beralih ke akun ${widget.store.account}');
                  },
                  onNotificationTap: () =>
                      widget.onToast('Ringkasan bulan ini sudah siap'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: Row(
                    children: [
                      for (final p in _periods)
                        Expanded(
                          child: _PeriodTabDark(
                            label: p,
                            isActive: p == _selectedPeriod,
                            onTap: () {
                              setState(() {
                                _selectedPeriod = p;
                                _activeBarIdx =
                                    kAnalyticsData[p]!.defaultActiveIndex;
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -26),
            child: Container(
              padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
              decoration: const BoxDecoration(
                color: SakuColors.bg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Ringkasan',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.6,
                              color: SakuColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(data.rangeLabel, style: SakuTheme.labelUpper()),
                        ],
                      ),
                      Material(
                        color: SakuColors.card,
                        borderRadius: BorderRadius.circular(999),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: widget.onViewHistory,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            child: Text(
                              'LIHAT RIWAYAT',
                              style: SakuTheme.labelUpper(
                                color: SakuColors.ink,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  _InteractiveBarChart(
                    bars: data.bars,
                    activeIndex: safeIdx,
                    tooltipValue: formatRupiah(activeValue),
                    tooltipDate: data.barDates[safeIdx],
                    axisStart: data.axisStart,
                    axisEnd: data.axisEnd,
                    onSelectBar: (idx) => setState(() => _activeBarIdx = idx),
                  ),
                  const SizedBox(height: 24),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.25,
                    children: [
                      _MetricCard(
                        label: 'PENGELUARAN',
                        value: data.spend,
                        subtitle: '4 REKENING',
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                      _MetricCard(
                        label: 'TABUNGAN',
                        value: data.save,
                        subtitle: '22,8%',
                        icon: Icons.savings_outlined,
                      ),
                      _MetricCard(
                        label: 'INVESTASI',
                        value: data.invest,
                        subtitle: '+14,2%',
                        subtitleColor: SakuColors.success,
                        icon: Icons.trending_up_rounded,
                      ),
                      const _MetricCard(
                        label: 'PINJAMAN',
                        value: 'Rp 0',
                        subtitle: 'LUNAS',
                        icon: Icons.layers_outlined,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodTabDark extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _PeriodTabDark({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: SakuTheme.labelUpper(
                color: isActive
                    ? SakuColors.ink
                    : Colors.white.withValues(alpha: 0.75),
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            if (isActive) ...[
              const SizedBox(width: 5),
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: SakuColors.ink,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InteractiveBarChart extends StatelessWidget {
  final List<double> bars;
  final int activeIndex;
  final String tooltipValue;
  final String tooltipDate;
  final String axisStart;
  final String axisEnd;
  final ValueChanged<int> onSelectBar;

  const _InteractiveBarChart({
    required this.bars,
    required this.activeIndex,
    required this.tooltipValue,
    required this.tooltipDate,
    required this.axisStart,
    required this.axisEnd,
    required this.onSelectBar,
  });

  @override
  Widget build(BuildContext context) {
    final alignmentX =
        (((activeIndex + 0.5) / bars.length) * 2 - 1).clamp(-0.72, 0.72);

    return Column(
      children: [
        Align(
          alignment: Alignment(alignmentX, 0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SakuColors.border),
              boxShadow: [
                BoxShadow(
                  color: SakuColors.ink.withValues(alpha: 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tooltipValue,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: SakuColors.ink,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  tooltipDate,
                  style: SakuTheme.labelUpper(fontSize: 9),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 148,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < bars.length; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onSelectBar(i),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        width: i == activeIndex ? 4 : 3.5,
                        height: (148 * bars[i]).clamp(14, 148),
                        decoration: BoxDecoration(
                          color: i == activeIndex
                              ? SakuColors.ink
                              : SakuColors.barMuted,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(axisStart, style: SakuTheme.labelUpper(fontSize: 9.5)),
            Text(axisEnd, style: SakuTheme.labelUpper(fontSize: 9.5)),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final String subtitle;
  final Color? subtitleColor;
  final IconData icon;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.subtitle,
    this.subtitleColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SakuColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  label,
                  style: SakuTheme.labelUpper(fontSize: 9.5),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, size: 17, color: SakuColors.muted),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: SakuTheme.amount(fontSize: 22, letterSpacing: -0.6),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: SakuTheme.labelUpper(
                  fontSize: 9.5,
                  color: subtitleColor ?? SakuColors.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
