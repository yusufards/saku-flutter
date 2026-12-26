import 'package:flutter/material.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';

class BerhasilScreen extends StatelessWidget {
  final TransferReceipt receipt;
  const BerhasilScreen({super.key, required this.receipt});

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final botPad = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: SakuColors.bg,
      body: Column(
        children: [
          Container(
            height: 270 + topPad * 0.5,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: SakuColors.successGradient,
            ),
            child: Stack(
              children: [
                Positioned(
                  top: topPad + 12,
                  right: 22,
                  child: Material(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).pop(),
                      child: const SizedBox(
                        width: 38,
                        height: 38,
                        child: Icon(
                          Icons.close_rounded,
                          size: 19,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: const Alignment(0, 0.35),
                  child: Container(
                    width: 82,
                    height: 82,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.28),
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 30,
                        color: SakuColors.success,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(22, 6, 22, botPad + 22),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        'TRANSFER BERHASIL',
                        style: SakuTheme.labelUpper(
                          color: SakuColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text.rich(
                          TextSpan(
                            text: formatRupiah(receipt.amount),
                            style: SakuTheme.amount(fontSize: 36),
                            children: [
                              TextSpan(
                                text: ',00',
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
                      const SizedBox(height: 6),
                      Text(
                        'Telah dikirim ke ${receipt.recipient.name}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: SakuColors.muted,
                        ),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: SakuColors.card,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            SummaryRow(
                              label: 'PENERIMA',
                              value: receipt.recipient.name,
                            ),
                            SummaryRow(
                              label: 'TUJUAN',
                              value: receipt.recipient.account,
                            ),
                            SummaryRow(
                              label: 'WAKTU',
                              value: receipt.timestampLabel,
                            ),
                            const SummaryRow(
                              label: 'BIAYA ADMIN',
                              value: 'Rp 0',
                              valueColor: SakuColors.success,
                            ),
                            const Divider(
                              color: SakuColors.border,
                              height: 18,
                            ),
                            SummaryRow(
                              label: 'NO. REFERENSI',
                              value: receipt.reference,
                              bold: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SakuPillButton(
                        label: 'KEMBALI KE BERANDA',
                        isPrimary: true,
                        height: 54,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(height: 10),
                      SakuPillButton(
                        label: 'BAGIKAN BUKTI',
                        icon: Icons.ios_share_rounded,
                        isPrimary: false,
                        height: 48,
                        onPressed: () =>
                            ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Bukti transfer siap dibagikan'),
                          ),
                        ),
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
