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

enum TxKind { transferOut, shopping, subscription, incoming }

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
