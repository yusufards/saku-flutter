import 'package:flutter/material.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';

class PengaturanScreen extends StatefulWidget {
  final SakuStore store;
  final void Function(String message) onToast;

  const PengaturanScreen({
    super.key,
    required this.store,
    required this.onToast,
  });

  @override
  State<PengaturanScreen> createState() => _PengaturanScreenState();
}

class _PengaturanScreenState extends State<PengaturanScreen> {
  bool _biometricEnabled = true;
  bool _notifEnabled = true;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;

    return SingleChildScrollView(
      padding: EdgeInsets.only(top: topPad, bottom: 112),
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
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 10, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pengaturan',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.6,
                    color: SakuColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text('AKUN & PREFERENSI', style: SakuTheme.labelUpper()),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: SakuColors.card,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: SakuColors.headerDeep,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          widget.store.avatarInitials,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.store.account == 'PRIBADI'
                                  ? widget.store.userName
                                  : 'Studio Saku',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: SakuColors.ink,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              widget.store.account == 'PRIBADI'
                                  ? '0812-9001-4455 · VERIFIED'
                                  : 'AKUN BISNIS · VERIFIED',
                              style: SakuTheme.labelUpper(fontSize: 9.5),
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
                const SizedBox(height: 24),
                Text('KEAMANAN', style: SakuTheme.labelUpper(fontSize: 9.5)),
                const SizedBox(height: 10),
                _SettingsGroup(
                  children: [
                    _SwitchRow(
                      icon: Icons.fingerprint_rounded,
                      title: 'Login Biometrik',
                      value: _biometricEnabled,
                      onChanged: (v) {
                        setState(() => _biometricEnabled = v);
                        widget.onToast(
                          v ? 'Biometrik diaktifkan' : 'Biometrik dinonaktifkan',
                        );
                      },
                    ),
                    const Divider(color: SakuColors.border, height: 1),
                    _SwitchRow(
                      icon: Icons.visibility_off_outlined,
                      title: 'Sembunyikan Saldo',
                      value: widget.store.hideBalance,
                      onChanged: (v) {
                        widget.store.setHideBalance(v);
                        widget.onToast(
                          v ? 'Saldo disembunyikan' : 'Saldo ditampilkan',
                        );
                      },
                    ),
                    const Divider(color: SakuColors.border, height: 1),
                    _ActionRow(
                      icon: Icons.lock_outline_rounded,
                      title: 'Ubah PIN Transaksi',
                      onTap: () =>
                          widget.onToast('Fitur ubah PIN segera tersedia'),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text('UMUM', style: SakuTheme.labelUpper(fontSize: 9.5)),
                const SizedBox(height: 10),
                _SettingsGroup(
                  children: [
                    _SwitchRow(
                      icon: Icons.notifications_none_rounded,
                      title: 'Notifikasi Transaksi',
                      value: _notifEnabled,
                      onChanged: (v) => setState(() => _notifEnabled = v),
                    ),
                    const Divider(color: SakuColors.border, height: 1),
                    _ActionRow(
                      icon: Icons.credit_card_outlined,
                      title: 'Kartu & Rekening Terhubung',
                      onTap: () => widget.onToast('2 rekening terhubung'),
                    ),
                    const Divider(color: SakuColors.border, height: 1),
                    _ActionRow(
                      icon: Icons.help_outline_rounded,
                      title: 'Pusat Bantuan',
                      onTap: () => widget.onToast('Bantuan Saku aktif 24/7'),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                SakuPillButton(
                  label: 'KELUAR AKUN',
                  icon: Icons.logout_rounded,
                  isPrimary: false,
                  height: 48,
                  onPressed: () {
                    widget.store.logout();
                  },
                ),
                const SizedBox(height: 14),
                Center(
                  child: Text(
                    'SAKU · VERSI 1.0.0',
                    style: SakuTheme.labelUpper(fontSize: 9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;
  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: SakuColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 19, color: SakuColors.ink),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w500,
                color: SakuColors.ink,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            activeThumbColor: SakuColors.ink,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Icon(icon, size: 19, color: SakuColors.ink),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                  color: SakuColors.ink,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: SakuColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}
