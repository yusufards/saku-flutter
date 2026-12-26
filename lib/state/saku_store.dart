import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/saku_models.dart';

class TransferReceipt {
  final RecipientItem recipient;
  final double amount;
  final String note;
  final String timestampLabel;
  final String reference;

  const TransferReceipt({
    required this.recipient,
    required this.amount,
    required this.note,
    required this.timestampLabel,
    required this.reference,
  });
}

class SakuStore extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = 'Arif Rahman';
  String _userEmail = 'arif@saku.id';
  int _navIndex = 0;
  String _account = 'PRIBADI';
  double _balance = 128450000.50;
  bool _showInviteBanner = true;
  bool _hideBalance = false;

  final List<TransactionItem> _transactions = [
    const TransactionItem(
      title: 'Transfer Uang',
      subtitle: 'KE: DIMAS PRATAMA',
      amount: 450000,
      timeLabel: '10:15 WIB',
      groupLabel: 'HARI INI, 27 FEB',
      kind: TxKind.transferOut,
    ),
    const TransactionItem(
      title: 'Toko Elektronik',
      subtitle: 'BELANJA',
      amount: 2499000,
      timeLabel: '11:30 WIB',
      groupLabel: 'HARI INI, 27 FEB',
      kind: TxKind.shopping,
    ),
    const TransactionItem(
      title: 'Langganan Musik',
      subtitle: 'HIBURAN',
      amount: 54900,
      timeLabel: '13:05 WIB',
      groupLabel: 'HARI INI, 27 FEB',
      kind: TxKind.subscription,
    ),
    const TransactionItem(
      title: 'Dana Masuk',
      subtitle: 'DARI: RINA WIJAYA',
      amount: 1250000,
      timeLabel: '16:40 WIB',
      groupLabel: 'KEMARIN, 26 FEB',
      kind: TxKind.incoming,
    ),
  ];

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;
  int get navIndex => _navIndex;
  String get account => _account;
  String get avatarInitials => _account == 'PRIBADI' ? 'AR' : 'BS';
  double get balance => _balance;
  bool get showInviteBanner => _showInviteBanner;
  bool get hideBalance => _hideBalance;
  List<TransactionItem> get transactions => List.unmodifiable(_transactions);

  void login({String? email, String? name}) {
    if (email != null && email.trim().isNotEmpty) {
      _userEmail = email.trim();
    }
    if (name != null && name.trim().isNotEmpty) {
      _userName = name.trim();
    }
    _isLoggedIn = true;
    _navIndex = 0;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void setHideBalance(bool value) {
    _hideBalance = value;
    notifyListeners();
  }

  void receiveMoney({
    required String methodLabel,
    required double amount,
  }) {
    _balance += amount;
    _transactions.insert(
      0,
      TransactionItem(
        title: 'Deposit $methodLabel',
        subtitle: 'TERIMA DANA · $methodLabel',
        amount: amount,
        timeLabel: 'Baru saja',
        groupLabel: 'HARI INI, 27 FEB',
        kind: TxKind.incoming,
      ),
    );
    notifyListeners();
  }

  void setNavIndex(int idx) {
    if (_navIndex == idx) return;
    _navIndex = idx;
    notifyListeners();
  }

  void toggleAccount() {
    _account = _account == 'PRIBADI' ? 'BISNIS' : 'PRIBADI';
    notifyListeners();
  }

  void dismissInviteBanner() {
    _showInviteBanner = false;
    notifyListeners();
  }

  TransferReceipt executeTransfer({
    required RecipientItem recipient,
    required double amount,
    required String note,
  }) {
    _balance = max(0, _balance - amount);
    final refSuffix = 1000 + Random().nextInt(8999);
    final ref = 'SKU-20260227-$refSuffix';

    _transactions.insert(
      0,
      TransactionItem(
        title: 'Transfer Uang',
        subtitle: 'KE: ${recipient.name.toUpperCase()}',
        amount: amount,
        timeLabel: 'Baru saja',
        groupLabel: 'HARI INI, 27 FEB',
        kind: TxKind.transferOut,
      ),
    );
    notifyListeners();

    return TransferReceipt(
      recipient: recipient,
      amount: amount,
      note: note,
      timestampLabel: '27 FEB 2026 · 14:22 WIB',
      reference: ref,
    );
  }
}
