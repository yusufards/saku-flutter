import 'package:flutter/material.dart';
import '../models/saku_models.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';

class TransaksiScreen extends StatefulWidget {
  final SakuStore store;
  final void Function(String message) onToast;

  const TransaksiScreen({
    super.key,
    required this.store,
    required this.onToast,
  });

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  static const _periods = ['HARI', 'MINGGU', 'BULAN', 'TAHUN'];
  String _selectedPeriod = 'MINGGU';

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final todayItems = widget.store.transactions
        .where((t) => t.groupLabel.startsWith('HARI INI'))
        .toList();
    final yesterdayItems = widget.store.transactions
        .where((t) => t.groupLabel.startsWith('KEMARIN'))
        .toList();

    return SingleChildScrollView(
      padding: EdgeInsets.only(top: topPad, bottom: 108),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SakuTopBar(
            darkOnLight: true,
            avatarInitials: widget.store.avatarInitials,
            accountLabel: widget.store.account,
            onMenuTap: () => widget.store.setNavIndex(0),
            onAccountTap: () {
              widget.store.toggleAccount();
              widget.onToast('Beralih ke akun ${widget.store.account}');
            },
            onNotificationTap: () =>
                widget.onToast('Tidak ada notifikasi baru'),
          ),
          if (widget.store.showInviteBanner)
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 6, 22, 22),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: SakuColors.bannerGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ajak teman',
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: -0.4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'DAPAT RP 50.000 PER UNDANGAN',
                                style: SakuTheme.labelUpper(
                                  color: Colors.white.withValues(alpha: 0.86),
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: widget.store.dismissInviteBanner,
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: () =>
                            widget.onToast('Tautan undangan Saku disalin!'),
                        child: Container(
                          height: 44,
                          alignment: Alignment.center,
                          child: Text(
                            '+ AJAK SEKARANG',
                            style: SakuTheme.labelUpper(
                              color: SakuColors.ink,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Transaksi',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.6,
                    color: SakuColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text('FEB 1 – 29, 2026', style: SakuTheme.labelUpper()),
                const SizedBox(height: 18),
                Row(
                  children: [
                    for (final p in _periods)
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedPeriod = p),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: p == _selectedPeriod
                                  ? SakuColors.card
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  p,
                                  style: SakuTheme.labelUpper(
                                    color: p == _selectedPeriod
                                        ? SakuColors.ink
                                        : SakuColors.muted,
                                    fontSize: 10,
                                    fontWeight: p == _selectedPeriod
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                  ),
                                ),
                                if (p == _selectedPeriod) ...[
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
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                const _GroupHeader(label: 'HARI INI, 27 FEB'),
                const SizedBox(height: 10),
                for (final tx in todayItems) _TxTile(item: tx),
                const SizedBox(height: 12),
                const _GroupHeader(label: 'KEMARIN, 26 FEB'),
                const SizedBox(height: 10),
                for (final tx in yesterdayItems) _TxTile(item: tx),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  final String label;
  const _GroupHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 4,
          decoration: const BoxDecoration(
            color: SakuColors.muted,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: SakuTheme.labelUpper(fontSize: 9.5)),
      ],
    );
  }
}

class _TxTile extends StatelessWidget {
  final TransactionItem item;
  const _TxTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final isIncoming = item.kind == TxKind.incoming;
    final isDarkBadge = item.kind == TxKind.shopping;
    final iconData = switch (item.kind) {
      TxKind.transferOut => Icons.north_east_rounded,
      TxKind.shopping => Icons.shopping_bag_outlined,
      TxKind.subscription => Icons.graphic_eq_rounded,
      TxKind.incoming => Icons.south_west_rounded,
      TxKind.cryptoBuy => Icons.currency_bitcoin_rounded,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SakuColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDarkBadge ? SakuColors.ink : Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              iconData,
              size: 19,
              color: isDarkBadge
                  ? Colors.white
                  : isIncoming
                      ? SakuColors.success
                      : SakuColors.ink,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: SakuColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  overflow: TextOverflow.ellipsis,
                  style: SakuTheme.labelUpper(fontSize: 9.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatRupiah(item.amount, showSign: isIncoming),
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: isIncoming ? SakuColors.success : SakuColors.ink,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.timeLabel,
                style: SakuTheme.labelUpper(fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
