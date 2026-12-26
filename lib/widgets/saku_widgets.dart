import 'package:flutter/material.dart';
import '../theme/saku_theme.dart';

class SakuTopBar extends StatelessWidget {
  final bool darkOnLight;
  final String avatarInitials;
  final String accountLabel;
  final VoidCallback onMenuTap;
  final VoidCallback onAccountTap;
  final VoidCallback onNotificationTap;

  const SakuTopBar({
    super.key,
    this.darkOnLight = false,
    required this.avatarInitials,
    required this.accountLabel,
    required this.onMenuTap,
    required this.onAccountTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = darkOnLight
        ? SakuColors.card
        : Colors.white.withValues(alpha: 0.16);
    final fgColor = darkOnLight ? SakuColors.ink : Colors.white;
    final avatarBg = darkOnLight
        ? SakuColors.headerDeep
        : Colors.white.withValues(alpha: 0.92);
    final avatarFg = darkOnLight ? Colors.white : SakuColors.headerDeep;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleIconButton(
            bgColor: bgColor,
            icon: Icons.grid_view_rounded,
            iconColor: fgColor,
            onTap: onMenuTap,
          ),
          Row(
            children: [
              Material(
                color: bgColor,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: onAccountTap,
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
                    child: Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: avatarBg,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            avatarInitials,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: avatarFg,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          accountLabel,
                          style: SakuTheme.labelUpper(color: fgColor),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: fgColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _CircleIconButton(
                bgColor: bgColor,
                icon: Icons.notifications_none_rounded,
                iconColor: fgColor,
                onTap: onNotificationTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final Color bgColor;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.bgColor,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bgColor,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 38,
          height: 38,
          child: Icon(icon, size: 19, color: iconColor),
        ),
      ),
    );
  }
}

class SakuPillButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isPrimary;
  final double height;
  final VoidCallback onPressed;

  const SakuPillButton({
    super.key,
    required this.label,
    this.icon,
    this.isPrimary = true,
    this.height = 52,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isPrimary ? SakuColors.ink : SakuColors.card;
    final fg = isPrimary ? Colors.white : SakuColors.ink;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onPressed,
        child: SizedBox(
          height: height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 17, color: fg),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: SakuTheme.labelUpper(
                  color: fg,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SakuBottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTap;

  const SakuBottomNav({
    super.key,
    required this.activeIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      (icon: Icons.home_outlined, activeIcon: Icons.home_rounded),
      (icon: Icons.bar_chart_rounded, activeIcon: Icons.bar_chart_rounded),
      (icon: Icons.swap_horiz_rounded, activeIcon: Icons.swap_horiz_rounded),
      (icon: Icons.settings_outlined, activeIcon: Icons.settings_rounded),
    ];

    final botPad = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(32, 0, 32, botPad + 16),
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: SakuColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: SakuColors.headerDeep.withValues(alpha: 0.10),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: SakuColors.ink.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (int i = 0; i < items.length; i++)
              _NavIconButton(
                icon: activeIndex == i ? items[i].activeIcon : items[i].icon,
                isActive: activeIndex == i,
                onTap: () => onTap(i),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavIconButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavIconButton({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive ? SakuColors.ink : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 22,
            color: isActive ? Colors.white : SakuColors.muted,
          ),
        ),
      ),
    );
  }
}

class MiniBarChart extends StatelessWidget {
  final List<double> bars;
  final Set<int> activeIndices;

  const MiniBarChart({
    super.key,
    required this.bars,
    required this.activeIndices,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (int i = 0; i < bars.length; i++)
            Container(
              width: 3,
              height: (52 * bars[i]).clamp(8, 52),
              decoration: BoxDecoration(
                color: activeIndices.contains(i)
                    ? SakuColors.ink
                    : SakuColors.barMuted,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
        ],
      ),
    );
  }
}

class SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: SakuTheme.labelUpper()),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: bold ? 15 : 13.5,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                color: valueColor ?? SakuColors.ink,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
