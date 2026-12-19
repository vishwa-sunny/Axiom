import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/commute_theme.dart';
import 'status_badge.dart';

/// Compact, high-contrast **Commute Streak & Rewards** card for the Home and
/// Profile screens. Always displays the demo-only disclaimer.
class StreakSummaryCard extends StatelessWidget {
  const StreakSummaryCard({
    super.key,
    required this.summary,
    required this.profileName,
    required this.onOpenDetails,
  });

  final StreakRewardSummary? summary;
  final String profileName;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    final s = summary;
    final currentStreak = s?.currentStreak ?? 0;
    final longestStreak = s?.longestStreak ?? 0;
    final points = s?.totalPoints ?? 0;
    final completed = s?.completedRideCount ?? 0;
    final nextTitle = s?.nextBadgeTitle;
    final nextCurr = s?.nextBadgeCurrent ?? 0;
    final nextTarget = s?.nextBadgeTarget ?? 1;
    final progress = nextTarget > 0 ? (nextCurr / nextTarget).clamp(0.0, 1.0) : 1.0;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [CommuteColors.navyDeep, CommuteColors.navyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: CommuteColors.navyDeep.withValues(alpha: 0.2),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onOpenDetails,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: CommuteColors.amber.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.local_fire_department_rounded,
                        color: CommuteColors.amber,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Commute Streak • $profileName',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Demo rewards — no cash value',
                            style: TextStyle(
                              color: CommuteColors.mint,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'View',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    _metricTile(
                      value: '$currentStreak d',
                      label: 'Current streak',
                      accent: CommuteColors.amber,
                    ),
                    const SizedBox(width: 10),
                    _metricTile(
                      value: '$points',
                      label: 'Commute pts',
                      accent: CommuteColors.mint,
                    ),
                    const SizedBox(width: 10),
                    _metricTile(
                      value: '$completed',
                      label: 'Completed',
                      accent: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (nextTitle != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Next badge: $nextTitle',
                        style: const TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '$nextCurr / $nextTarget',
                        style: const TextStyle(
                          color: CommuteColors.mint,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      backgroundColor: Colors.white.withValues(alpha: 0.14),
                      valueColor: const AlwaysStoppedAnimation(CommuteColors.mint),
                    ),
                  ),
                ] else ...[
                  Row(
                    children: [
                      const StatusBadge(
                        label: 'All demo badges unlocked!',
                        tone: StatusTone.teal,
                        icon: Icons.workspace_premium_rounded,
                        compact: true,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Best streak: $longestStreak days',
                        style: const TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _metricTile({
    required String value,
    required String label,
    required Color accent,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFCBD5E1),
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
