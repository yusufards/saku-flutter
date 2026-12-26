import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/saku_models.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import 'saku_widgets.dart';

Future<void> showTerimaSheet({
  required BuildContext context,
  required SakuStore store,
  required void Function(String message) onToast,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SakuColors.bg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => _TerimaSheetBody(
      store: store,
      onToast: onToast,
    ),
  );
}

class _TerimaSheetBody extends StatefulWidget {
  final SakuStore store;
  final void Function(String message) onToast;

  const _TerimaSheetBody({
    required this.store,
    required this.onToast,
  });

  @override
  State<_TerimaSheetBody> createState() => _TerimaSheetBodyState();
}

class _TerimaSheetBodyState extends State<_TerimaSheetBody> {
  int _selectedIdx = 0;

  @override
  Widget build(BuildContext context) {
    final method = kDepositMethods[_selectedIdx];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: SakuColors.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Terima Dana',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'PILIH QRIS ATAU VIRTUAL ACCOUNT',
                      style: SakuTheme.labelUpper(fontSize: 9.5),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Horizontal Bank / QRIS Chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: kDepositMethods.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (ctx, i) {
                  final m = kDepositMethods[i];
                  final active = i == _selectedIdx;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedIdx = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: active ? SakuColors.ink : SakuColors.card,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        m.shortCode,
                        style: SakuTheme.labelUpper(
                          color: active ? Colors.white : SakuColors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: SakuColors.card,
                borderRadius: BorderRadius.circular(20),
              ),
              child: method.isQris
                  ? Column(
                      children: [
                        Container(
                          width: 176,
                          height: 176,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: SakuColors.border),
                          ),
                          child: CustomPaint(
                            painter: _FakeQrPainter(),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'QRIS · ${widget.store.userName.toUpperCase()}',
                          style: SakuTheme.labelUpper(
                            color: SakuColors.ink,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          method.vaNumber,
                          style: SakuTheme.labelUpper(fontSize: 9.5),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          method.note,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: SakuColors.mutedDark,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          method.name.toUpperCase(),
                          style: SakuTheme.labelUpper(
                            color: SakuColors.headerDeep,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                method.vaNumber,
                                style: SakuTheme.amount(
                                  fontSize: 21,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Clipboard.setData(
                                  ClipboardData(text: method.vaNumber),
                                );
                                widget.onToast(
                                  'No. VA ${method.shortCode} disalin',
                                );
                              },
                              icon: const Icon(
                                Icons.copy_rounded,
                                size: 19,
                                color: SakuColors.ink,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'A/N ${widget.store.userName}',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: SakuColors.ink,
                          ),
                        ),
                        const Divider(color: SakuColors.border, height: 22),
                        Text(
                          method.note,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: SakuColors.mutedDark,
                          ),
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 16),
            SakuPillButton(
              label: 'SIMULASI TERIMA RP 500.000',
              icon: Icons.south_west_rounded,
              isPrimary: true,
              height: 52,
              onPressed: () {
                widget.store.receiveMoney(
                  methodLabel: method.shortCode,
                  amount: 500000,
                );
                Navigator.of(context).pop();
                widget.onToast(
                  'Berhasil terima Rp 500.000 via ${method.shortCode}!',
                );
              },
            ),
            const SizedBox(height: 10),
            SakuPillButton(
              label: method.isQris ? 'SIMPAN KODE QR' : 'SALIN NOMOR VA',
              icon: method.isQris
                  ? Icons.download_rounded
                  : Icons.copy_rounded,
              isPrimary: false,
              height: 46,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: method.vaNumber));
                widget.onToast(
                  method.isQris
                      ? 'Kode QRIS siap disimpan'
                      : 'No. VA ${method.shortCode} disalin',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder QR pattern painter (zero external dependency).
class _FakeQrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = SakuColors.ink;
    const grid = 15;
    final cell = size.width / grid;

    void drawFinder(int gx, int gy) {
      final rect = Rect.fromLTWH(gx * cell, gy * cell, 4 * cell, 4 * cell);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(cell * 0.5)),
        paint,
      );
      final inner = Rect.fromLTWH(
        (gx + 0.7) * cell,
        (gy + 0.7) * cell,
        2.6 * cell,
        2.6 * cell,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(inner, Radius.circular(cell * 0.25)),
        Paint()..color = Colors.white,
      );
      final dot = Rect.fromLTWH(
        (gx + 1.35) * cell,
        (gy + 1.35) * cell,
        1.3 * cell,
        1.3 * cell,
      );
      canvas.drawRect(dot, paint);
    }

    drawFinder(0, 0);
    drawFinder(grid - 4, 0);
    drawFinder(0, grid - 4);

    for (int y = 0; y < grid; y++) {
      for (int x = 0; x < grid; x++) {
        final inTopLeft = x < 5 && y < 5;
        final inTopRight = x >= grid - 5 && y < 5;
        final inBottomLeft = x < 5 && y >= grid - 5;
        if (inTopLeft || inTopRight || inBottomLeft) continue;
        final hash = (x * 7 + y * 13 + x * y * 3) % 5;
        if (hash < 2) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(x * cell + 1, y * cell + 1, cell - 2, cell - 2),
              Radius.circular(cell * 0.2),
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
