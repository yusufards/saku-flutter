import 'package:flutter/material.dart';
import '../models/saku_models.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';
import 'berhasil_screen.dart';

class KirimScreen extends StatefulWidget {
  final SakuStore store;
  const KirimScreen({super.key, required this.store});

  @override
  State<KirimScreen> createState() => _KirimScreenState();
}

class _KirimScreenState extends State<KirimScreen> {
  static const _quickAmounts = [
    (label: 'Rp 100rb', amount: 100000.0),
    (label: 'Rp 250rb', amount: 250000.0),
    (label: 'Rp 500rb', amount: 500000.0),
    (label: 'Rp 1jt', amount: 1000000.0),
  ];

  int _selectedRcpIdx = 0;
  double _amount = 1500000;
  final String _note = 'Makan siang & proyek';

  void _openNumpad() {
    String digits = _amount.floor().toString();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: SakuColors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final parsed = double.tryParse(digits.isEmpty ? '0' : digits) ?? 0;

            void press(String key) {
              setSheetState(() {
                if (key == 'DEL') {
                  digits = digits.isNotEmpty
                      ? digits.substring(0, digits.length - 1)
                      : '';
                } else {
                  final next = (digits == '0' ? '' : digits) + key;
                  if (next.length <= 10) digits = next;
                }
              });
            }

            final keys = [
              ['1', '2', '3'],
              ['4', '5', '6'],
              ['7', '8', '9'],
              ['000', '0', 'DEL'],
            ];

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: SakuColors.border,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text('ATUR NOMINAL', style: SakuTheme.labelUpper()),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        formatRupiah(parsed),
                        style: SakuTheme.amount(fontSize: 34),
                      ),
                    ),
                    const SizedBox(height: 18),
                    for (final row in keys)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            for (int i = 0; i < row.length; i++) ...[
                              if (i > 0) const SizedBox(width: 10),
                              Expanded(
                                child: Material(
                                  color: SakuColors.card,
                                  borderRadius: BorderRadius.circular(14),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(14),
                                    onTap: () => press(row[i]),
                                    child: Container(
                                      height: 52,
                                      alignment: Alignment.center,
                                      child: row[i] == 'DEL'
                                          ? const Icon(
                                              Icons.backspace_outlined,
                                              size: 20,
                                              color: SakuColors.ink,
                                            )
                                          : Text(
                                              row[i],
                                              style: const TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                                color: SakuColors.ink,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    const SizedBox(height: 6),
                    SakuPillButton(
                      label: 'SIMPAN NOMINAL',
                      isPrimary: true,
                      height: 50,
                      onPressed: () {
                        setState(() => _amount = parsed > 0 ? parsed : 10000);
                        Navigator.of(sheetCtx).pop();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _confirm() {
    final recipient = kRecipients[_selectedRcpIdx];
    final receipt = widget.store.executeTransfer(
      recipient: recipient,
      amount: _amount,
      note: _note,
    );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BerhasilScreen(receipt: receipt),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final botPad = MediaQuery.of(context).padding.bottom;
    final recipient = kRecipients[_selectedRcpIdx];

    return Scaffold(
      backgroundColor: SakuColors.bg,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(22, topPad + 12, 22, 42),
            decoration: const BoxDecoration(
              gradient: SakuColors.headerCompactGradient,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _GlassCircleBtn(
                  icon: Icons.arrow_back_rounded,
                  onTap: () => Navigator.of(context).pop(),
                ),
                const Text(
                  'Kirim Uang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                _GlassCircleBtn(
                  icon: Icons.help_outline_rounded,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Transfer sesama Saku gratis 24/7'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -26),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: SakuColors.bg,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(22, 24, 22, botPad + 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('PENERIMA', style: SakuTheme.labelUpper()),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  for (int i = 0; i < kRecipients.length; i++)
                                    GestureDetector(
                                      onTap: () =>
                                          setState(() => _selectedRcpIdx = i),
                                      child: AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 180),
                                        width: 50,
                                        height: 50,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: i == _selectedRcpIdx
                                              ? Colors.white
                                              : SakuColors.card,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: i == _selectedRcpIdx
                                                ? SakuColors.ink
                                                : Colors.transparent,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Text(
                                          kRecipients[i].initials,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: SakuColors.ink,
                                          ),
                                        ),
                                      ),
                                    ),
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xFFC7CCCE),
                                        width: 1.2,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add_rounded,
                                      color: SakuColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: SakuColors.card,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      alignment: Alignment.center,
                                      decoration: const BoxDecoration(
                                        color: SakuColors.headerDeep,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        recipient.initials,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            recipient.name,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            recipient.account.toUpperCase(),
                                            style: SakuTheme.labelUpper(
                                              fontSize: 9.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      color: SakuColors.muted,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 28),
                              Center(
                                child: Text(
                                  'NOMINAL TRANSFER',
                                  style: SakuTheme.labelUpper(),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Center(
                                child: GestureDetector(
                                  onTap: _openNumpad,
                                  child: Column(
                                    children: [
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text.rich(
                                          TextSpan(
                                            text: formatRupiah(_amount),
                                            style: SakuTheme.amount(fontSize: 38),
                                            children: [
                                              TextSpan(
                                                text: ',00',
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
                                      const SizedBox(height: 4),
                                      Text(
                                        'Ketuk nominal untuk ubah manual',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: SakuColors.muted
                                              .withValues(alpha: 0.9),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Center(
                                child: Text(
                                  'SALDO TERSEDIA: ${formatRupiah(widget.store.balance).toUpperCase()}',
                                  style: SakuTheme.labelUpper(fontSize: 9.5),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  for (int i = 0;
                                      i < _quickAmounts.length;
                                      i++) ...[
                                    if (i > 0) const SizedBox(width: 6),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => setState(
                                          () =>
                                              _amount = _quickAmounts[i].amount,
                                        ),
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 160),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: _amount ==
                                                    _quickAmounts[i].amount
                                                ? SakuColors.ink
                                                : SakuColors.card,
                                            borderRadius:
                                                BorderRadius.circular(999),
                                          ),
                                          child: Text(
                                            _quickAmounts[i].label,
                                            style: TextStyle(
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w600,
                                              color: _amount ==
                                                      _quickAmounts[i].amount
                                                  ? Colors.white
                                                  : SakuColors.ink,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 24),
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
                                      label: 'CATATAN',
                                      value: _note,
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
                                      label: 'TOTAL TRANSFER',
                                      value: formatRupiah(_amount),
                                      bold: true,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SakuPillButton(
                        label: 'KONFIRMASI & KIRIM',
                        icon: Icons.north_east_rounded,
                        isPrimary: true,
                        height: 54,
                        onPressed: _confirm,
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: Text(
                          'TERENKRIPSI & INSTAN 24/7',
                          style: SakuTheme.labelUpper(fontSize: 9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassCircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GlassCircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.18),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 38,
          height: 38,
          child: Icon(icon, size: 19, color: Colors.white),
        ),
      ),
    );
  }
}
