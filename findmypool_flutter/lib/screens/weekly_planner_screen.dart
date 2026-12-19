import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/status_badge.dart';

/// Live **Weekly Commute Planner** backed by Serverpod's `getWeeklyPlanner`.
///
/// Reflects actual persisted requests (`Confirmed`, `Pending request`) and live
/// deterministic match results (`Match available`, `Alternative suggested`,
/// `No ride found`, `No trip selected`) for Monday–Sunday.
class WeeklyPlannerScreen extends StatelessWidget {
  const WeeklyPlannerScreen({
    super.key,
    required this.controller,
    required this.onOpenFindRide,
  });

  final CommuteController controller;
  final VoidCallback onOpenFindRide;

  StatusTone _tone(PlannerDayStatus status) => switch (status) {
    PlannerDayStatus.confirmed => StatusTone.success,
    PlannerDayStatus.pending => StatusTone.warning,
    PlannerDayStatus.available => StatusTone.teal,
    PlannerDayStatus.alternative => StatusTone.indigo,
    PlannerDayStatus.noMatch => StatusTone.danger,
    PlannerDayStatus.unselected => StatusTone.neutral,
  };

  IconData _icon(PlannerDayStatus status) => switch (status) {
    PlannerDayStatus.confirmed => Icons.check_circle_rounded,
    PlannerDayStatus.pending => Icons.hourglass_top_rounded,
    PlannerDayStatus.available => Icons.directions_car_rounded,
    PlannerDayStatus.alternative => Icons.auto_awesome_rounded,
    PlannerDayStatus.noMatch => Icons.search_off_rounded,
    PlannerDayStatus.unselected => Icons.remove_circle_outline_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final entries = controller.weeklyPlanner;
        final isWide = MediaQuery.sizeOf(context).width >= 820;

        return RefreshIndicator(
          onRefresh: controller.refreshWeeklyPlanner,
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
                          'Weekly Commute Planner',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Computed live from your requests and matching rides in Serverpod.',
                          style: TextStyle(
                            fontSize: 13,
                            color: CommuteColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.outlined(
                    tooltip: 'Refresh planner',
                    onPressed: controller.refreshWeeklyPlanner,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Card(
                color: CommuteColors.navyDeep,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${controller.plannerPickupStop} → ${controller.plannerDropStop}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${CommuteFormat.rideTypeLabel(controller.plannerRideType)} • '
                        '${CommuteFormat.formatMinutes(controller.plannerStartMinutes)}–${CommuteFormat.formatMinutes(controller.plannerEndMinutes)}',
                        style: const TextStyle(
                          color: CommuteColors.mint,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final day in CommuteFormat.allDays)
                            FilterChip(
                              label: Text(CommuteFormat.shortDay(day)),
                              selected: controller.plannerSelectedDays.contains(day),
                              selectedColor: CommuteColors.mintSoft,
                              onSelected: (sel) {
                                final next = [...controller.plannerSelectedDays];
                                if (sel && !next.contains(day)) {
                                  next.add(day);
                                } else if (!sel) {
                                  next.remove(day);
                                }
                                controller.updatePlannerPreferences(
                                  selectedDays: next,
                                );
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (final entry in entries) ...[
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: CommuteColors.surfaceSubtle,
                      child: Icon(
                        _icon(entry.status),
                        color: CommuteColors.navy,
                        size: 20,
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            CommuteFormat.displayDay(entry.day),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5,
                            ),
                          ),
                        ),
                        StatusBadge(
                          label: entry.statusLabel,
                          tone: _tone(entry.status),
                          compact: true,
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        entry.summary,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: CommuteColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onOpenFindRide,
                icon: const Icon(Icons.search_rounded),
                label: const Text('Update Route & Search Rides'),
              ),
            ],
          ),
        );
      },
    );
  }
}
