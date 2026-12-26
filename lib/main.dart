import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/analitik_screen.dart';
import 'screens/beranda_screen.dart';
import 'screens/kirim_screen.dart';
import 'screens/login_screen.dart';
import 'screens/pengaturan_screen.dart';
import 'screens/transaksi_screen.dart';
import 'state/saku_store.dart';
import 'theme/saku_theme.dart';
import 'widgets/saku_widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const SakuApp());
}

class SakuApp extends StatefulWidget {
  const SakuApp({super.key});

  @override
  State<SakuApp> createState() => _SakuAppState();
}

class _SakuAppState extends State<SakuApp> {
  final SakuStore _store = SakuStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        return MaterialApp(
          title: 'Saku',
          debugShowCheckedModeBanner: false,
          theme: SakuTheme.light(),
          home: _store.isLoggedIn
              ? MainShell(store: _store)
              : LoginScreen(store: _store),
        );
      },
    );
  }
}

class MainShell extends StatelessWidget {
  final SakuStore store;
  const MainShell({super.key, required this.store});

  void _showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 86),
          duration: const Duration(milliseconds: 1800),
        ),
      );
  }

  void _openKirim(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => KirimScreen(store: store),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final isLightHeader = store.navIndex >= 2;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: isLightHeader
              ? SystemUiOverlayStyle.dark
              : SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: SakuColors.bg,
            body: Stack(
              children: [
                IndexedStack(
                  index: store.navIndex,
                  children: [
                    BerandaScreen(
                      store: store,
                      onSendTap: () => _openKirim(context),
                      onToast: (msg) => _showToast(context, msg),
                    ),
                    AnalitikScreen(
                      store: store,
                      onViewHistory: () => store.setNavIndex(2),
                      onToast: (msg) => _showToast(context, msg),
                    ),
                    TransaksiScreen(
                      store: store,
                      onToast: (msg) => _showToast(context, msg),
                    ),
                    PengaturanScreen(
                      store: store,
                      onToast: (msg) => _showToast(context, msg),
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SakuBottomNav(
                    activeIndex: store.navIndex,
                    onTap: store.setNavIndex,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
