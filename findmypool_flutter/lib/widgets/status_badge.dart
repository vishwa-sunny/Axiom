// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/commute_theme.dart';

enum StatusTone {
  success,
  warning,
  danger,
  info,
  neutral,
  teal,
  indigo,
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.tone = StatusTone.neutral,
    this.icon,
    this.compact = false,
  });

  final String label;
  final StatusTone tone;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      StatusTone.success => (CommuteColors.successSoft, CommuteColors.success),
      StatusTone.warning => (CommuteColors.amberSoft, const Color(0xFFB45309)),
      StatusTone.danger => (CommuteColors.coralSoft, CommuteColors.coral),
      StatusTone.info => (CommuteColors.surfaceSubtle, CommuteColors.navy),
      StatusTone.neutral => (CommuteColors.surfaceSubtle, CommuteColors.textMuted),
      StatusTone.teal => (CommuteColors.mintSoft, const Color(0xFF0F766E)),
      StatusTone.indigo => (CommuteColors.indigoSoft, CommuteColors.indigo),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 12 : 14, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontSize: compact ? 11 : 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
