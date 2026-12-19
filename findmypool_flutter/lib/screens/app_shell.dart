// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import 'find_ride_screen.dart';
import 'home_screen.dart';
import 'my_rides_screen.dart';
import 'offer_ride_screen.dart';
import 'profile_selector_screen.dart';
import 'streaks_rewards_screen.dart';
import 'weekly_planner_screen.dart';

/// Responsive navigation shell for Commute IQ.
///
/// Uses a bottom [NavigationBar] on mobile widths (<820px) and a [NavigationRail]
/// on desktop/tablet widths (>=820px), with a persistent demo profile switcher.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.isInitializing) {
          return Scaffold(
            backgroundColor: CommuteColors.navyDeep,
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.route_rounded,
                    color: CommuteColors.mint,
                    size: 52,
                  ),
                  SizedBox(height: 14),
                  Text(
                    'COMMUTE IQ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Smarter Matches. Better Commutes.',
                    style: TextStyle(
                      color: CommuteColors.mint,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 24),
                  CircularProgressIndicator(color: CommuteColors.mint),
                ],
              ),
            ),
          );
        }

        if (controller.globalError != null && controller.profiles.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('COMMUTE IQ')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cloud_off_rounded,
                      size: 48,
                      color: CommuteColors.coral,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Could not connect to the Commute IQ server.',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      controller.globalError!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: CommuteColors.textSecondary),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: controller.initialize,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final isWide = MediaQuery.sizeOf(context).width >= 820;
        final currentIndex = controller.currentTabIndex;
        final activeProfile = controller.activeProfile;
        final pendingBadge = controller.pendingIncomingCount;
        final streakPoints = controller.streakRewards?.totalPoints ?? 0;

        final screens = [
          HomeScreen(
            controller: controller,
            onNavigateTab: controller.setTab,
          ),
          FindRideScreen(controller: controller),
          OfferRideScreen(controller: controller),
          MyRidesScreen(controller: controller),
          WeeklyPlannerScreen(
            controller: controller,
            onOpenFindRide: () => controller.setTab(1),
          ),
          StreaksRewardsScreen(controller: controller),
        ];

        final destinations = <({IconData icon, IconData selectedIcon, String label, int badge})>[
          (
            icon: Icons.home_outlined,
            selectedIcon: Icons.home_rounded,
            label: 'Home',
            badge: 0,
          ),
          (
            icon: Icons.search_outlined,
            selectedIcon: Icons.search_rounded,
            label: 'Find',
            badge: 0,
          ),
          (
            icon: Icons.add_road_outlined,
            selectedIcon: Icons.add_road_rounded,
            label: 'Offer',
            badge: 0,
          ),
          (
            icon: Icons.commute_outlined,
            selectedIcon: Icons.commute_rounded,
            label: 'My Rides',
            badge: pendingBadge,
          ),
          (
            icon: Icons.calendar_today_outlined,
            selectedIcon: Icons.calendar_month_rounded,
            label: 'Planner',
            badge: 0,
          ),
          (
            icon: Icons.local_fire_department_outlined,
            selectedIcon: Icons.local_fire_department_rounded,
            label: 'Rewards',
            badge: 0,
          ),
        ];

        return Scaffold(
          appBar: AppBar(
            title: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.route_rounded, color: CommuteColors.mint, size: 22),
                SizedBox(width: 8),
                Text('COMMUTE IQ'),
              ],
            ),
            actions: [
              // Live Commute Points pill shortcut to Streaks & Rewards
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: CommuteColors.amber,
                ),
                onPressed: () => controller.setTab(5),
                icon: const Icon(Icons.local_fire_department_rounded, size: 18),
                label: Text(
                  '${controller.streakRewards?.currentStreak ?? 0}d • $streakPoints pts',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Switch demo profile',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ProfileSelectorScreen(
                        controller: controller,
                        popOnSelect: true,
                      ),
                    ),
                  );
                },
                icon: CircleAvatar(
                  radius: 15,
                  backgroundColor: CommuteColors.teal,
                  child: Text(
                    activeProfile?.avatarInitials ?? '?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
          ),
          body: isWide
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: currentIndex,
                      onDestinationSelected: controller.setTab,
                      labelType: NavigationRailLabelType.all,
                      backgroundColor: CommuteColors.surface,
                      indicatorColor: CommuteColors.mintSoft,
                      destinations: [
                        for (final d in destinations)
                          NavigationRailDestination(
                            icon: d.badge > 0
                                ? Badge(
                                    label: Text('${d.badge}'),
                                    child: Icon(d.icon),
                                  )
                                : Icon(d.icon),
                            selectedIcon: Icon(
                              d.selectedIcon,
                              color: CommuteColors.teal,
                            ),
                            label: Text(d.label),
                          ),
                      ],
                    ),
                    const VerticalDivider(width: 1, color: CommuteColors.border),
                    Expanded(
                      child: IndexedStack(
                        index: currentIndex,
                        children: screens,
                      ),
                    ),
                  ],
                )
              : IndexedStack(
                  index: currentIndex,
                  children: screens,
                ),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: currentIndex,
                  onDestinationSelected: controller.setTab,
                  destinations: [
                    for (final d in destinations)
                      NavigationDestination(
                        icon: d.badge > 0
                            ? Badge(
                                label: Text('${d.badge}'),
                                child: Icon(d.icon),
                              )
                            : Icon(d.icon),
                        selectedIcon: Icon(d.selectedIcon),
                        label: d.label,
                      ),
                  ],
                ),
        );
      },
    );
  }
}
