import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/status_badge.dart';

/// Dedicated **Commute Streak & Rewards** screen.
///
/// Clearly displays:
/// - Current streak, longest streak, completed rides, most recent completed day
/// - Current Commute Points + "Demo rewards — no cash value" label
/// - Earned badges (`First Shared Ride`, `3-Day Streak`, `5-Day Streak`)
/// - Progress toward the next badge
/// - Transparent rules explanation
/// - Quick demo completion actions (both driver & rider must confirm)
/// - Persisted points ledger (`RewardLedgerEntry` rows from Serverpod)
class StreaksRewardsScreen extends StatelessWidget {
  const StreaksRewardsScreen({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final profile = controller.activeProfile;
        final summary = controller.streakRewards;
        final eligibleRequests =
            controller.activeProfileConfirmedOrCompletedRequests;
        final isWide = MediaQuery.sizeOf(context).width >= 820;

        return RefreshIndicator(
          onRefresh: controller.refreshAll,
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 28 : 16,
              vertical: 20,
            ),
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Commute Streak & Rewards',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: CommuteColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Demo rewards — no cash value. Track consecutive completed shared rides.',
                          style: TextStyle(
                            fontSize: 13,
                            color: CommuteColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const StatusBadge(
                    label: 'Demo rewards',
                    tone: StatusTone.warning,
                    icon: Icons.workspace_premium_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              if (summary == null)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                )
              else ...[
                // Hero Stats Banner
                _StreakHeroBanner(
                  profileName: profile?.displayName ?? 'Demo User',
                  summary: summary,
                ),
                const SizedBox(height: 18),

                // Next Badge Progress Card
                _NextBadgeCard(summary: summary),
                const SizedBox(height: 18),

                // Badges Grid / List
                const Text(
                  'Demo Badges',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: CommuteColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                if (isWide)
                  Row(
                    children: [
                      for (var i = 0; i < summary.badges.length; i++) ...[
                        Expanded(child: _BadgeCard(badge: summary.badges[i])),
                        if (i < summary.badges.length - 1)
                          const SizedBox(width: 12),
                      ],
                    ],
                  )
                else
                  Column(
                    children: [
                      for (final badge in summary.badges) ...[
                        _BadgeCard(badge: badge),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
                const SizedBox(height: 20),

                // Demo Completion Actions
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Demo Completion Confirmation',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: CommuteColors.textPrimary,
                        ),
                      ),
                    ),
                    const StatusBadge(
                      label: 'Demo method',
                      tone: StatusTone.info,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'A confirmed ride counts only after BOTH driver and rider mark it completed. '
                  'Switch demo profiles to confirm the second side.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: CommuteColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                if (eligibleRequests.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: const [
                          Icon(
                            Icons.event_available_outlined,
                            color: CommuteColors.textMuted,
                            size: 32,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'No confirmed rides to complete yet.',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Request and accept a ride first. Pending and declined rides cannot earn points.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: CommuteColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final req in eligibleRequests) ...[
                    _CompletionTile(
                      request: req,
                      activeProfileId: profile?.id ?? -1,
                      isBusy: controller.isBusy,
                      onMarkComplete: () async {
                        try {
                          final updated = await controller.markRideCompleted(
                            req.id!,
                          );
                          if (!context.mounted) return;
                          final msg = updated.status ==
                                  RideRequestStatus.completed
                              ? 'Ride completed! +10 demo Commute Points awarded to both participants.'
                              : 'Your completion is saved. Waiting for the other participant to confirm.';
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(msg)),
                          );
                        } catch (e) {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('$e')),
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                  ],

                const SizedBox(height: 18),

                // Rules Explanation Card
                _RulesCard(timezoneLabel: summary.timezoneLabel),
                const SizedBox(height: 18),

                // Points Ledger
                const Text(
                  'Points History (Serverpod Ledger)',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: CommuteColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                if (summary.recentLedger.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(18),
                      child: Text(
                        'No Commute Points earned yet for this demo profile.',
                        style: TextStyle(color: CommuteColors.textSecondary),
                      ),
                    ),
                  )
                else
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < summary.recentLedger.length; i++) ...[
                          ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: CommuteColors.mintSoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.bolt_rounded,
                                color: Color(0xFF0F766E),
                              ),
                            ),
                            title: Text(
                              summary.recentLedger[i].reason,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13.5,
                              ),
                            ),
                            subtitle: Text(
                              'Trip date (IST): ${summary.recentLedger[i].tripDate}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            trailing: Text(
                              '+${summary.recentLedger[i].points} pts',
                              style: const TextStyle(
                                color: CommuteColors.success,
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          if (i < summary.recentLedger.length - 1)
                            const Divider(height: 1),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                Text(
                  summary.disclaimer,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: CommuteColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _StreakHeroBanner extends StatelessWidget {
  const _StreakHeroBanner({
    required this.profileName,
    required this.summary,
  });

  final String profileName;
  final StreakRewardSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [CommuteColors.navyDeep, CommuteColors.navyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Icon(
                Icons.local_fire_department_rounded,
                color: CommuteColors.amber,
                size: 28,
              ),
              Text(
                '$profileName\'s Commute Streak',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const StatusBadge(
                label: 'Demo rewards — no cash value',
                tone: StatusTone.warning,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _statBox(
                '${summary.currentStreak} ${summary.currentStreak == 1 ? 'day' : 'days'}',
                'Current Streak',
                CommuteColors.amber,
              ),
              _statBox(
                '${summary.longestStreak} ${summary.longestStreak == 1 ? 'day' : 'days'}',
                'Longest Streak',
                CommuteColors.mint,
              ),
              _statBox(
                '${summary.totalPoints} pts',
                'Commute Points',
                const Color(0xFF38BDF8),
              ),
              _statBox(
                '${summary.completedRideCount}',
                'Completed Rides',
                Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.event_note_rounded,
                color: Color(0xFF94A3B8),
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                summary.mostRecentCompletedDate == null
                    ? 'Most recent completed-ride day: None yet'
                    : 'Most recent completed-ride day: ${summary.mostRecentCompletedDate} (IST)',
                style: const TextStyle(
                  color: Color(0xFFCBD5E1),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(String value, String label, Color accent) {
    return Container(
      constraints: const BoxConstraints(minWidth: 130),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: accent,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _NextBadgeCard extends StatelessWidget {
  const _NextBadgeCard({required this.summary});

  final StreakRewardSummary summary;

  @override
  Widget build(BuildContext context) {
    final nextTitle = summary.nextBadgeTitle;
    final curr = summary.nextBadgeCurrent;
    final target = summary.nextBadgeTarget;
    final pct = target > 0 ? (curr / target).clamp(0.0, 1.0) : 1.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: nextTitle == null
            ? const Row(
                children: [
                  Icon(
                    Icons.workspace_premium_rounded,
                    color: CommuteColors.teal,
                    size: 28,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'All current demo badges unlocked! Keep completing shared rides to maintain your streak.',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Progress toward $nextTitle',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                        ),
                      ),
                      Text(
                        '$curr / $target',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: CommuteColors.teal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: pct,
                      minHeight: 10,
                      backgroundColor: CommuteColors.surfaceSubtle,
                      valueColor: const AlwaysStoppedAnimation(CommuteColors.teal),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({required this.badge});

  final RewardBadgeStatus badge;

  @override
  Widget build(BuildContext context) {
    final progress = badge.targetProgress > 0
        ? (badge.currentProgress / badge.targetProgress).clamp(0.0, 1.0)
        : 0.0;
    final icon = switch (badge.badgeId) {
      'first_shared_ride' => Icons.emoji_transportation_rounded,
      'streak_3_day' => Icons.local_fire_department_rounded,
      'streak_5_day' => Icons.workspace_premium_rounded,
      _ => Icons.stars_rounded,
    };

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: badge.unlocked ? CommuteColors.teal : CommuteColors.border,
          width: badge.unlocked ? 1.8 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: badge.unlocked
                        ? CommuteColors.mintSoft
                        : CommuteColors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: badge.unlocked
                        ? const Color(0xFF0F766E)
                        : CommuteColors.textMuted,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    badge.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                    ),
                  ),
                ),
                StatusBadge(
                  label: badge.unlocked ? 'Unlocked' : 'Locked',
                  tone: badge.unlocked ? StatusTone.success : StatusTone.neutral,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              badge.description,
              style: const TextStyle(
                fontSize: 12.5,
                color: CommuteColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                backgroundColor: CommuteColors.surfaceSubtle,
                valueColor: AlwaysStoppedAnimation(
                  badge.unlocked ? CommuteColors.teal : CommuteColors.navyLight,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '${badge.currentProgress} / ${badge.targetProgress}',
              style: const TextStyle(
                fontSize: 11.5,
                color: CommuteColors.textMuted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompletionTile extends StatelessWidget {
  const _CompletionTile({
    required this.request,
    required this.activeProfileId,
    required this.isBusy,
    required this.onMarkComplete,
  });

  final RideRequest request;
  final int activeProfileId;
  final bool isBusy;
  final VoidCallback onMarkComplete;

  @override
  Widget build(BuildContext context) {
    final isDriver = request.driverProfileId == activeProfileId;
    final iMarked =
        isDriver ? request.driverMarkedComplete : request.riderMarkedComplete;
    final isCompleted = request.status == RideRequestStatus.completed;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${request.pickupStop} → ${request.dropStop}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
                StatusBadge(
                  label: CommuteFormat.statusLabel(request.status),
                  tone: isCompleted ? StatusTone.teal : StatusTone.success,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${CommuteFormat.displayDay(request.travelDay)} (${request.tripDate}) • '
              '${CommuteFormat.formatMinutes(request.pickupMinutes)} • '
              'Driver: ${request.driverName} | Rider: ${request.riderName}',
              style: const TextStyle(
                fontSize: 12.5,
                color: CommuteColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                StatusBadge(
                  label: request.driverMarkedComplete
                      ? 'Driver confirmed ✓'
                      : 'Driver pending',
                  tone: request.driverMarkedComplete
                      ? StatusTone.success
                      : StatusTone.neutral,
                  compact: true,
                ),
                StatusBadge(
                  label: request.riderMarkedComplete
                      ? 'Rider confirmed ✓'
                      : 'Rider pending',
                  tone: request.riderMarkedComplete
                      ? StatusTone.success
                      : StatusTone.neutral,
                  compact: true,
                ),
                if (request.pointsAwarded)
                  const StatusBadge(
                    label: '+10 pts awarded',
                    tone: StatusTone.teal,
                    compact: true,
                  ),
              ],
            ),
            if (!isCompleted) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: isBusy || iMarked ? null : onMarkComplete,
                  icon: Icon(
                    iMarked ? Icons.hourglass_top_rounded : Icons.task_alt_rounded,
                    size: 18,
                  ),
                  label: Text(
                    iMarked
                        ? 'Confirmed — awaiting other participant'
                        : 'Mark ride completed (demo)',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RulesCard extends StatelessWidget {
  const _RulesCard({required this.timezoneLabel});

  final String timezoneLabel;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: CommuteColors.surfaceSubtle,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.rule_rounded, color: CommuteColors.navy, size: 18),
                SizedBox(width: 8),
                Text(
                  'How Commute Points & Streaks work',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              '• Each completed shared ride awards 10 Commute Points per participant.',
              style: TextStyle(fontSize: 12.5, color: CommuteColors.textSecondary),
            ),
            const Text(
              '• Both driver and rider must confirm completion before a ride counts.',
              style: TextStyle(fontSize: 12.5, color: CommuteColors.textSecondary),
            ),
            const Text(
              '• Pending, declined, or uncompleted confirmed rides earn 0 points.',
              style: TextStyle(fontSize: 12.5, color: CommuteColors.textSecondary),
            ),
            const Text(
              '• Repeated completion taps or duplicate requests cannot award points twice.',
              style: TextStyle(fontSize: 12.5, color: CommuteColors.textSecondary),
            ),
            const Text(
              '• Multiple completed rides on the same calendar day count as 1 streak day.',
              style: TextStyle(fontSize: 12.5, color: CommuteColors.textSecondary),
            ),
            const Text(
              '• Consecutive completed-ride days extend the streak; skipping a day resets it.',
              style: TextStyle(fontSize: 12.5, color: CommuteColors.textSecondary),
            ),
            Text(
              '• Timezone used for streak calendar days: $timezoneLabel.',
              style: const TextStyle(
                fontSize: 12.5,
                color: CommuteColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Demo rewards — no cash value, discounts, or coupons.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFFB45309),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
