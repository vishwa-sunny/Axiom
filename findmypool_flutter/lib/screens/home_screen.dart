import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/route_timeline.dart';
import '../widgets/status_badge.dart';
import '../widgets/streak_summary_card.dart';
import 'profile_selector_screen.dart';
import 'saved_requests_screen.dart';

/// Welcome / Home screen for Commute IQ.
///
/// Highlights the brand ("COMMUTE IQ — Smarter Matches. Better Commutes."),
/// active demo profile & campus selector, live Commute Streak & Rewards card,
/// quick action shortcuts, and campus ride discovery preview.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
  });

  final CommuteController controller;
  final void Function(int index) onNavigateTab;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final profile = controller.activeProfile;
        final campus = controller.selectedCampus;
        final isWide = MediaQuery.sizeOf(context).width >= 820;

        return RefreshIndicator(
          onRefresh: controller.refreshAll,
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 28 : 16,
              vertical: 20,
            ),
            children: [
              // Brand Hero Card
              _HeroBanner(
                profile: profile,
                campus: campus,
                campuses: controller.campuses,
                onSwitchProfile: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ProfileSelectorScreen(
                        controller: controller,
                        popOnSelect: true,
                      ),
                    ),
                  );
                },
                onSelectCampus: controller.selectCampus,
                onFindRide: () => onNavigateTab(1),
                onOfferRide: () => onNavigateTab(2),
              ),
              const SizedBox(height: 18),

              // Streaks & Rewards summary card
              StreakSummaryCard(
                summary: controller.streakRewards,
                profileName: profile?.displayName ?? 'Demo User',
                onOpenDetails: () => onNavigateTab(5),
              ),
              const SizedBox(height: 18),

              // Quick Action grid
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: CommuteColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: isWide ? 4 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: isWide ? 1.55 : 1.45,
                children: [
                  _QuickActionCard(
                    icon: Icons.search_rounded,
                    color: CommuteColors.teal,
                    bg: CommuteColors.mintSoft,
                    title: 'Find a Ride',
                    subtitle: 'Route & time match',
                    onTap: () => onNavigateTab(1),
                  ),
                  _QuickActionCard(
                    icon: Icons.add_road_rounded,
                    color: CommuteColors.indigo,
                    bg: CommuteColors.indigoSoft,
                    title: 'Offer a Ride',
                    subtitle: 'Post stops & seats',
                    onTap: () => onNavigateTab(2),
                  ),
                  _QuickActionCard(
                    icon: Icons.calendar_view_week_rounded,
                    color: const Color(0xFFB45309),
                    bg: CommuteColors.amberSoft,
                    title: 'Weekly Planner',
                    subtitle: 'Mon–Sun live status',
                    onTap: () => onNavigateTab(4),
                  ),
                  _QuickActionCard(
                    icon: Icons.bookmark_border_rounded,
                    color: CommuteColors.coral,
                    bg: CommuteColors.coralSoft,
                    title: 'Saved Requests',
                    subtitle: 'Demand & alerts',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => SavedRequestsScreen(
                            controller: controller,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // Pending incoming alert for drivers
              if (controller.pendingIncomingCount > 0) ...[
                Card(
                  color: CommuteColors.amberSoft,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(
                      color: CommuteColors.amber.withValues(alpha: 0.5),
                    ),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.notifications_active_rounded,
                      color: Color(0xFFB45309),
                    ),
                    title: Text(
                      '${controller.pendingIncomingCount} pending ride ${controller.pendingIncomingCount == 1 ? 'request' : 'requests'} waiting',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF92400E),
                      ),
                    ),
                    subtitle: const Text(
                      'Open My Rides to accept or decline.',
                      style: TextStyle(color: Color(0xFF78350F)),
                    ),
                    trailing: TextButton(
                      onPressed: () => onNavigateTab(3),
                      child: const Text('Review'),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
              ],

              // Campus Rides Discovery
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Active Rides • ${campus?.name ?? 'Campus'}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: CommuteColors.textPrimary,
                      ),
                    ),
                  ),
                  const StatusBadge(
                    label: 'Illustrative demo data',
                    tone: StatusTone.neutral,
                    compact: true,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (controller.campusRides.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.directions_car_outlined,
                          size: 36,
                          color: CommuteColors.textMuted,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'No active rides for this campus yet.',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Post a sample ride using Offer a Ride to see it here.',
                          style: TextStyle(color: CommuteColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                )
              else
                for (final rideWithStops in controller.campusRides) ...[
                  _CampusRidePreviewCard(
                    rideWithStops: rideWithStops,
                    onSearchSimilar: () => onNavigateTab(1),
                  ),
                  const SizedBox(height: 12),
                ],

              const SizedBox(height: 8),
              const _HonestyFooterNote(),
            ],
          ),
        );
      },
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.profile,
    required this.campus,
    required this.campuses,
    required this.onSwitchProfile,
    required this.onSelectCampus,
    required this.onFindRide,
    required this.onOfferRide,
  });

  final DemoProfile? profile;
  final Campus? campus;
  final List<Campus> campuses;
  final VoidCallback onSwitchProfile;
  final Future<void> Function(Campus) onSelectCampus;
  final VoidCallback onFindRide;
  final VoidCallback onOfferRide;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: CommuteColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CommuteColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: CommuteColors.navy,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.route_rounded,
                      color: CommuteColors.mint,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'COMMUTE IQ',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: CommuteColors.navyDeep,
                        ),
                      ),
                      Text(
                        'Smarter Matches. Better Commutes.',
                        style: TextStyle(
                          fontSize: 12,
                          color: CommuteColors.teal,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              ActionChip(
                avatar: CircleAvatar(
                  backgroundColor: CommuteColors.mintSoft,
                  child: Text(
                    profile?.avatarInitials ?? '?',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F766E),
                    ),
                  ),
                ),
                label: Text(
                  '${profile?.displayName ?? 'Profile'} (Demo)',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                onPressed: onSwitchProfile,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Replace manual WhatsApp ride searches with clear route, time, and recurring-day matches.',
            style: TextStyle(
              fontSize: 14,
              color: CommuteColors.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          if (campuses.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'Campus:',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: CommuteColors.textMuted,
                  ),
                ),
                for (final c in campuses)
                  ChoiceChip(
                    label: Text(c.name),
                    selected: c.id == campus?.id,
                    onSelected: (_) => onSelectCampus(c),
                    selectedColor: CommuteColors.mintSoft,
                    labelStyle: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: c.id == campus?.id
                          ? const Color(0xFF0F766E)
                          : CommuteColors.textPrimary,
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: onFindRide,
                icon: const Icon(Icons.search_rounded, size: 18),
                label: const Text('Find a Ride'),
              ),
              OutlinedButton.icon(
                onPressed: onOfferRide,
                icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
                label: const Text('Offer a Ride'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.color,
    required this.bg,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final Color bg;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: CommuteColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: CommuteColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CampusRidePreviewCard extends StatelessWidget {
  const _CampusRidePreviewCard({
    required this.rideWithStops,
    required this.onSearchSimilar,
  });

  final RideWithStops rideWithStops;
  final VoidCallback onSearchSimilar;

  @override
  Widget build(BuildContext context) {
    final ride = rideWithStops.ride;
    final hasAnySeat = rideWithStops.availableSeatsByDay.values.any((c) => c > 0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  CommuteFormat.rideTypeIcon(ride.rideType),
                  color: CommuteColors.navy,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '${ride.driverName} • ${CommuteFormat.rideTypeLabel(ride.rideType)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const StatusBadge(
                        label: 'Demo profile',
                        tone: StatusTone.neutral,
                        compact: true,
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  label: hasAnySeat ? 'Available' : 'Full',
                  tone: hasAnySeat ? StatusTone.success : StatusTone.danger,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: 10),
            RouteTimeline(stops: rideWithStops.stops),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final day in ride.recurringDays)
                  StatusBadge(
                    label:
                        '${CommuteFormat.shortDay(day)}: ${rideWithStops.availableSeatsByDay[day] ?? 0} left',
                    tone: (rideWithStops.availableSeatsByDay[day] ?? 0) > 0
                        ? StatusTone.teal
                        : StatusTone.danger,
                    compact: true,
                  ),
              ],
            ),
            if (ride.notes != null && ride.notes!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                ride.notes!,
                style: const TextStyle(
                  fontSize: 12,
                  color: CommuteColors.textMuted,
                ),
              ),
            ],
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onSearchSimilar,
                icon: const Icon(Icons.search_rounded, size: 16),
                label: const Text('Check Match'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HonestyFooterNote extends StatelessWidget {
  const _HonestyFooterNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CommuteColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Text(
        'Prototype scope: Uses predefined sample routes, illustrative pickup timings, '
        'deterministic matching rules (not AI/ML), and demo-only streaks & points with '
        'no cash value. Live GPS, traffic, and student ID verification are not claimed.',
        style: TextStyle(
          fontSize: 11.5,
          color: CommuteColors.textMuted,
          height: 1.4,
        ),
      ),
    );
  }
}
