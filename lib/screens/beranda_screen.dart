import 'package:flutter/material.dart';
import '../models/saku_models.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';
import '../widgets/terima_sheet.dart';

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
    final botPad = MediaQuery.of(context).padding.bottom;
    final intBalance = formatRupiah(store.balance);
    final decBalance = extractDecimals(store.balance);
    final hidden = store.hideBalance;

    return Padding(
      padding: EdgeInsets.only(bottom: botPad + 76),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Atmospheric header expands/shrinks automatically to fit screen
          Expanded(
            child: Container(
              decoration:
                  const BoxDecoration(gradient: SakuColors.heroGradient),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: topPad),
                    child: SakuTopBar(
                      avatarInitials: store.avatarInitials,
                      accountLabel: store.account,
                      onMenuTap: () => onToast('Multi-chain wallet · v1.0'),
                      onAccountTap: () {
                        store.toggleAccount();
                        onToast('Beralih ke akun ${store.account}');
                      },
                      onNotificationTap: () =>
                          onToast('Tidak ada notifikasi baru'),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'TOTAL ASET WALLET',
                              style: SakuTheme.labelUpper(
                                color: SakuColors.mutedDark,
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => store.setHideBalance(!hidden),
                              child: Icon(
                                hidden
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                size: 16,
                                color: SakuColors.mutedDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: hidden
                              ? Text(
                                  'Rp ••• ••• •••',
                                  style: SakuTheme.amount(fontSize: 34),
                                )
                              : Text.rich(
                                  TextSpan(
                                    text: intBalance,
                                    style: SakuTheme.amount(fontSize: 36),
                                    children: [
                                      TextSpan(
                                        text: decBalance,
                                        style: SakuTheme.amount(
                                          fontSize: 36,
                                          fontWeight: FontWeight.w400,
                                          color: SakuColors.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: SakuColors.success.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '+4,2% · 24 JAM',
                            style: SakuTheme.labelUpper(
                              color: SakuColors.success,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Action pills: Kirim & Terima (QRIS/Bank)
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 18),
            child: Row(
              children: [
                Expanded(
                  child: SakuPillButton(
                    label: 'KIRIM',
                    icon: Icons.north_east_rounded,
                    isPrimary: true,
                    height: 50,
                    onPressed: onSendTap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SakuPillButton(
                    label: 'TERIMA',
                    icon: Icons.south_west_rounded,
                    isPrimary: false,
                    height: 50,
                    onPressed: () => showTerimaSheet(
                      context: context,
                      store: store,
                      onToast: onToast,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Quick deposit channel chips
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('TERIMA VIA', style: SakuTheme.labelUpper(fontSize: 9.5)),
                GestureDetector(
                  onTap: () => showTerimaSheet(
                    context: context,
                    store: store,
                    onToast: onToast,
                  ),
                  child: Text(
                    'LIHAT SEMUA',
                    style: SakuTheme.labelUpper(
                      fontSize: 9.5,
                      color: SakuColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: kDepositMethods.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (ctx, i) {
                final m = kDepositMethods[i];
                return GestureDetector(
                  onTap: () => showTerimaSheet(
                    context: context,
                    store: store,
                    onToast: onToast,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: SakuColors.card,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      m.shortCode,
                      style: SakuTheme.labelUpper(
                        color: SakuColors.ink,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          // Crypto Wallet Assets Carousel
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 10),
            child: Text(
              'PORTOFOLIO KRIPTO',
              style: SakuTheme.labelUpper(fontSize: 9.5),
            ),
          ),
          SizedBox(
            height: 162,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: kCryptoAssets.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final asset = kCryptoAssets[index];
                return Container(
                  width: 154,
                  padding: const EdgeInsets.all(14),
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
                          Text(
                            asset.symbol,
                            style: SakuTheme.labelUpper(
                              color: SakuColors.ink,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            asset.change24h,
                            style: SakuTheme.labelUpper(
                              fontSize: 9.5,
                              color: SakuColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      MiniBarChart(
                        bars: asset.bars,
                        activeIndices: asset.activeIndices,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hidden ? 'Rp •••••' : formatRupiah(asset.idrValue),
                            overflow: TextOverflow.ellipsis,
                            style: SakuTheme.amount(
                              fontSize: 16,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            asset.holdingLabel,
                            style: SakuTheme.labelUpper(fontSize: 9.5),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
