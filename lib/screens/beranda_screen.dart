import 'package:flutter/material.dart';
import '../models/saku_models.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';

class BerandaScreen extends StatelessWidget {
  final SakuStore store;
  final VoidCallback onSendTap;
  final void Function(String message) onToast;

  const BerandaScreen({
    super.key,
    required this.store,
    required this.onSendTap,
    required this.onToast,
  });

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final intBalance = formatRupiah(store.balance);
    final decBalance = extractDecimals(store.balance);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 112),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            constraints: BoxConstraints(minHeight: 440 + topPad * 0.4),
            decoration: const BoxDecoration(gradient: SakuColors.heroGradient),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: topPad),
                  child: SakuTopBar(
                    avatarInitials: store.avatarInitials,
                    accountLabel: store.account,
                    onMenuTap: () => onToast('Menu akun & kartu segera hadir'),
                    onAccountTap: () {
                      store.toggleAccount();
                      onToast('Beralih ke akun ${store.account}');
                    },
                    onNotificationTap: () => onToast('Tidak ada notifikasi baru'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 140, 24, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SALDO DOMPET',
                        style: SakuTheme.labelUpper(color: SakuColors.mutedDark),
                      ),
                      const SizedBox(height: 10),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text.rich(
                          TextSpan(
                            text: intBalance,
                            style: SakuTheme.amount(fontSize: 38),
                            children: [
                              TextSpan(
                                text: decBalance,
                                style: SakuTheme.amount(
                                  fontSize: 38,
                                  fontWeight: FontWeight.w400,
                                  color: SakuColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 26),
            child: Row(
              children: [
                Expanded(
                  child: SakuPillButton(
                    label: 'KIRIM',
                    icon: Icons.north_east_rounded,
                    isPrimary: true,
                    onPressed: onSendTap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SakuPillButton(
                    label: 'TERIMA',
                    icon: Icons.south_west_rounded,
                    isPrimary: false,
                    onPressed: () =>
                        onToast('Nomor VA Saku disalin: 8801 0812 9001'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 178,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: kPockets.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final pocket = kPockets[index];
                return Container(
                  width: 156,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: SakuColors.card,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(pocket.label, style: SakuTheme.labelUpper()),
                      MiniBarChart(
                        bars: pocket.bars,
                        activeIndices: pocket.activeIndices,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pocket.valueLabel,
                            style: SakuTheme.amount(
                              fontSize: 20,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            pocket.delta,
                            style: SakuTheme.labelUpper(fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
