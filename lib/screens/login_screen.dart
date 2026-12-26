import 'package:flutter/material.dart';
import '../state/saku_store.dart';
import '../theme/saku_theme.dart';
import '../widgets/saku_widgets.dart';

class LoginScreen extends StatefulWidget {
  final SakuStore store;
  const LoginScreen({super.key, required this.store});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isRegister = false;
  bool _obscure = true;
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController(text: 'arif@saku.id');
  final _passCtrl = TextEditingController(text: '123456');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    widget.store.login(
      email: _emailCtrl.text,
      name: _isRegister ? _nameCtrl.text : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final botPad = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: SakuColors.bg,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(26, topPad + 44, 26, 52),
            decoration: const BoxDecoration(
              gradient: SakuColors.headerCompactGradient,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'S',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  _isRegister ? 'Buat Akun Saku' : 'Selamat Datang',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.6,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _isRegister
                      ? 'Satu dompet untuk Rupiah & aset kripto.'
                      : 'Masuk ke dompet Saku & portofolio kripto kamu.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: Colors.white.withValues(alpha: 0.86),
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
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(24, 26, 24, botPad + 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Mode toggle pills
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: SakuColors.card,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _ModeTab(
                                label: 'MASUK',
                                active: !_isRegister,
                                onTap: () => setState(() => _isRegister = false),
                              ),
                            ),
                            Expanded(
                              child: _ModeTab(
                                label: 'DAFTAR',
                                active: _isRegister,
                                onTap: () => setState(() => _isRegister = true),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      if (_isRegister) ...[
                        Text('NAMA LENGKAP', style: SakuTheme.labelUpper()),
                        const SizedBox(height: 8),
                        _SakuField(
                          controller: _nameCtrl,
                          hint: 'Arif Rahman',
                          icon: Icons.person_outline_rounded,
                        ),
                        const SizedBox(height: 16),
                      ],
                      Text('EMAIL ATAU NO. HP', style: SakuTheme.labelUpper()),
                      const SizedBox(height: 8),
                      _SakuField(
                        controller: _emailCtrl,
                        hint: 'nama@email.com',
                        icon: Icons.alternate_email_rounded,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 16),
                      Text('PIN / PASSWORD', style: SakuTheme.labelUpper()),
                      const SizedBox(height: 8),
                      _SakuField(
                        controller: _passCtrl,
                        hint: '••••••',
                        icon: Icons.lock_outline_rounded,
                        obscureText: _obscure,
                        suffix: IconButton(
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 19,
                            color: SakuColors.muted,
                          ),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                      const SizedBox(height: 26),
                      SakuPillButton(
                        label: _isRegister ? 'DAFTAR & MASUK' : 'MASUK SEKARANG',
                        icon: Icons.arrow_forward_rounded,
                        isPrimary: true,
                        height: 54,
                        onPressed: _submit,
                      ),
                      const SizedBox(height: 12),
                      SakuPillButton(
                        label: 'MASUK DENGAN BIOMETRIK',
                        icon: Icons.fingerprint_rounded,
                        isPrimary: false,
                        height: 50,
                        onPressed: _submit,
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          'MODE DEMO · TERENKRIPSI END-TO-END',
                          style: SakuTheme.labelUpper(fontSize: 9.5),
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

class _ModeTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ModeTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 11),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: SakuTheme.labelUpper(
            color: active ? SakuColors.ink : SakuColors.muted,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _SakuField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffix;

  const _SakuField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: SakuColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: SakuColors.ink,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: SakuColors.muted),
          prefixIcon: Icon(icon, size: 19, color: SakuColors.muted),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}
