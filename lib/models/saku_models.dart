class PocketItem {
  final String label;
  final String valueLabel;
  final String delta;
  final List<double> bars;
  final Set<int> activeIndices;

  const PocketItem({
    required this.label,
    required this.valueLabel,
    required this.delta,
    required this.bars,
    required this.activeIndices,
  });
}

class RecipientItem {
  final String initials;
  final String name;
  final String account;

  const RecipientItem({
    required this.initials,
    required this.name,
    required this.account,
  });
}

enum TxKind { transferOut, shopping, subscription, incoming, cryptoBuy }

class CryptoAsset {
  final String symbol;
  final String name;
  final String holdingLabel;
  final double idrValue;
  final String change24h;
  final bool isPositive;
  final List<double> bars;
  final Set<int> activeIndices;

  const CryptoAsset({
    required this.symbol,
    required this.name,
    required this.holdingLabel,
    required this.idrValue,
    required this.change24h,
    required this.isPositive,
    required this.bars,
    required this.activeIndices,
  });
}

class DepositMethod {
  final String id;
  final String name;
  final String shortCode;
  final String vaNumber;
  final String note;
  final bool isQris;

  const DepositMethod({
    required this.id,
    required this.name,
    required this.shortCode,
    required this.vaNumber,
    required this.note,
    this.isQris = false,
  });
}

class TransactionItem {
  final String title;
  final String subtitle;
  final double amount;
  final String timeLabel;
  final String groupLabel;
  final TxKind kind;

  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.timeLabel,
    required this.groupLabel,
    required this.kind,
  });
}

class AnalyticsPeriodData {
  final String rangeLabel;
  final String axisStart;
  final String axisEnd;
  final String spend;
  final String save;
  final String invest;
  final List<double> bars;
  final List<String> barDates;
  final int defaultActiveIndex;
  final double multiplier;

  const AnalyticsPeriodData({
    required this.rangeLabel,
    required this.axisStart,
    required this.axisEnd,
    required this.spend,
    required this.save,
    required this.invest,
    required this.bars,
    required this.barDates,
    required this.defaultActiveIndex,
    required this.multiplier,
  });
}

const kCryptoAssets = <CryptoAsset>[
  CryptoAsset(
    symbol: 'BTC',
    name: 'Bitcoin',
    holdingLabel: '0,042 BTC',
    idrValue: 64250000,
    change24h: '+4,8%',
    isPositive: true,
    bars: [0.30, 0.48, 0.42, 0.64, 0.52, 0.78, 0.68, 0.92, 0.74, 0.86],
    activeIndices: {5, 7, 9},
  ),
  CryptoAsset(
    symbol: 'ETH',
    name: 'Ethereum',
    holdingLabel: '0,85 ETH',
    idrValue: 38400000,
    change24h: '+2,3%',
    isPositive: true,
    bars: [0.40, 0.36, 0.54, 0.48, 0.72, 0.60, 0.80, 0.66, 0.58, 0.70],
    activeIndices: {4, 6},
  ),
  CryptoAsset(
    symbol: 'SOL',
    name: 'Solana',
    holdingLabel: '6,20 SOL',
    idrValue: 16800000,
    change24h: '+7,4%',
    isPositive: true,
    bars: [0.24, 0.38, 0.50, 0.42, 0.66, 0.58, 0.84, 0.72, 0.90, 0.95],
    activeIndices: {6, 8, 9},
  ),
  CryptoAsset(
    symbol: 'USDT',
    name: 'Tether USD',
    holdingLabel: '560 USDT',
    idrValue: 9000000,
    change24h: '+0,1%',
    isPositive: true,
    bars: [0.58, 0.60, 0.59, 0.62, 0.61, 0.60, 0.63, 0.62, 0.61, 0.62],
    activeIndices: {6, 9},
  ),
];

const kDepositMethods = <DepositMethod>[
  DepositMethod(
    id: 'qris',
    name: 'QRIS Instan',
    shortCode: 'QRIS',
    vaNumber: 'ID10260008841902',
    note: 'Scan dari semua e-wallet & mobile banking.',
    isQris: true,
  ),
  DepositMethod(
    id: 'bca',
    name: 'Bank BCA',
    shortCode: 'BCA',
    vaNumber: '3901 0812 9001 4455',
    note: 'm-BCA → m-Transfer → BCA Virtual Account.',
  ),
  DepositMethod(
    id: 'bri',
    name: 'Bank BRI',
    shortCode: 'BRI',
    vaNumber: '8881 0812 9001 4455',
    note: 'BRImo → Pembayaran → BRIVA.',
  ),
  DepositMethod(
    id: 'mandiri',
    name: 'Bank Mandiri',
    shortCode: 'MDR',
    vaNumber: '8950 8081 2900 1445',
    note: 'Livin\' → Bayar → Multipayment Saku.',
  ),
  DepositMethod(
    id: 'jago',
    name: 'Bank Jago',
    shortCode: 'JAGO',
    vaNumber: '5091 2008 1290 0144',
    note: 'Transfer bebas biaya antar kantong Saku.',
  ),
  DepositMethod(
    id: 'bni',
    name: 'Bank BNI',
    shortCode: 'BNI',
    vaNumber: '8277 0812 9001 4455',
    note: 'BNI Mobile → Transfer → Virtual Account Billing.',
  ),
  DepositMethod(
    id: 'seabank',
    name: 'SeaBank',
    shortCode: 'SEA',
    vaNumber: '7821 0812 9001 4455',
    note: 'Instan 24/7 tanpa biaya admin.',
  ),
];

const kPockets = <PocketItem>[
  PocketItem(
    label: 'BISNIS',
    valueLabel: 'Rp 72,5jt',
    delta: '12,4%',
    bars: [0.35, 0.60, 0.40, 0.75, 0.50, 0.95, 0.55, 0.82, 0.45, 0.30],
    activeIndices: {3, 5, 7},
  ),
  PocketItem(
    label: 'TABUNGAN',
    valueLabel: 'Rp 38,2jt',
    delta: '22,8%',
    bars: [0.28, 0.42, 0.38, 0.58, 0.85, 0.60, 0.92, 0.50, 0.38, 0.26],
    activeIndices: {4, 6},
  ),
  PocketItem(
    label: 'LIBURAN',
    valueLabel: 'Rp 17,7jt',
    delta: '8,2%',
    bars: [0.22, 0.48, 0.70, 0.40, 0.54, 0.88, 0.38, 0.45, 0.62, 0.30],
    activeIndices: {2, 5},
  ),
];

const kRecipients = <RecipientItem>[
  RecipientItem(initials: 'DP', name: 'Dimas Pratama', account: 'Saku · 0812-3456-7890'),
  RecipientItem(initials: 'RW', name: 'Rina Wijaya', account: 'Saku · 0813-8890-4421'),
  RecipientItem(initials: 'BS', name: 'Budi Santoso', account: 'Bank · 1290-0087-3312'),
  RecipientItem(initials: 'NS', name: 'Nadia Sari', account: 'Saku · 0856-1120-9087'),
];

const kAnalyticsData = <String, AnalyticsPeriodData>{
  'HARI': AnalyticsPeriodData(
    rangeLabel: '27 FEB 2026',
    axisStart: '00:00',
    axisEnd: '23:59',
    spend: 'Rp 450rb',
    save: 'Rp 38,2jt',
    invest: 'Rp 24,6jt',
    bars: [0.22, 0.18, 0.28, 0.35, 0.50, 0.42, 0.66, 0.72, 0.48, 0.38, 0.60, 0.88, 0.54, 0.44, 0.62, 0.76, 0.48, 0.30, 0.26, 0.36, 0.40, 0.28, 0.20, 0.16],
    barDates: ['01:00', '02:00', '03:00', '04:00', '05:00', '06:00', '07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00', '22:00', '23:00', '23:59'],
    defaultActiveIndex: 11,
    multiplier: 820000,
  ),
  'MINGGU': AnalyticsPeriodData(
    rangeLabel: '21 – 27 FEB 2026',
    axisStart: 'SEN',
    axisEnd: 'MIN',
    spend: 'Rp 3,2jt',
    save: 'Rp 38,2jt',
    invest: 'Rp 24,6jt',
    bars: [0.42, 0.58, 0.48, 0.72, 0.64, 0.52, 0.92, 0.68, 0.50, 0.44, 0.62, 0.78, 0.56, 0.40, 0.68, 0.82, 0.54, 0.46, 0.38, 0.60, 0.70, 0.50, 0.44, 0.52],
    barDates: ['SEN', 'SEN', 'SEN', 'SEL', 'SEL', 'SEL', 'RAB', 'RAB', 'RAB', 'KAM', 'KAM', 'KAM', 'JUM', 'JUM', 'JUM', 'SAB', 'SAB', 'SAB', 'MIN', 'MIN', 'MIN', 'MIN', 'MIN', 'MIN'],
    defaultActiveIndex: 6,
    multiplier: 1120000,
  ),
  'BULAN': AnalyticsPeriodData(
    rangeLabel: 'FEB 1 – 29, 2026',
    axisStart: '1 FEB',
    axisEnd: '29 FEB',
    spend: 'Rp 12,8jt',
    save: 'Rp 38,2jt',
    invest: 'Rp 24,6jt',
    bars: [0.34, 0.48, 0.38, 0.62, 0.32, 0.50, 0.66, 0.44, 0.28, 0.56, 0.74, 0.46, 0.96, 0.52, 0.38, 0.64, 0.48, 0.34, 0.58, 0.78, 0.46, 0.36, 0.52, 0.40],
    barDates: ['1 FEB', '2 FEB', '3 FEB', '4 FEB', '6 FEB', '7 FEB', '8 FEB', '10 FEB', '11 FEB', '12 FEB', '13 FEB', '14 FEB', '15 FEB', '16 FEB', '18 FEB', '19 FEB', '20 FEB', '21 FEB', '23 FEB', '24 FEB', '25 FEB', '26 FEB', '28 FEB', '29 FEB'],
    defaultActiveIndex: 12,
    multiplier: 1600000,
  ),
  'TAHUN': AnalyticsPeriodData(
    rangeLabel: 'JAN – DES 2026',
    axisStart: 'JAN',
    axisEnd: 'DES',
    spend: 'Rp 148jt',
    save: 'Rp 38,2jt',
    invest: 'Rp 24,6jt',
    bars: [0.50, 0.62, 0.48, 0.70, 0.64, 0.80, 0.56, 0.68, 0.74, 0.88, 0.60, 0.94, 0.72, 0.64, 0.58, 0.70, 0.82, 0.66, 0.54, 0.76, 0.62, 0.58, 0.80, 0.72],
    barDates: ['JAN', 'JAN', 'FEB', 'FEB', 'MAR', 'MAR', 'APR', 'APR', 'MEI', 'MEI', 'JUN', 'JUN', 'JUL', 'JUL', 'AGU', 'AGU', 'SEP', 'SEP', 'OKT', 'OKT', 'NOV', 'NOV', 'DES', 'DES'],
    defaultActiveIndex: 11,
    multiplier: 12400000,
  ),
};
