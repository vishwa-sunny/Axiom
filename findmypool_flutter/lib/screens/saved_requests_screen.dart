// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/status_badge.dart';

/// Displays:
/// 1. The active rider's saved unmatched requests.
/// 2. Privacy-friendly, aggregate area-level demand for drivers
///    (e.g., "3 demo users are looking for a ride from Kompally on Wednesday.").
class SavedRequestsScreen extends StatelessWidget {
  const SavedRequestsScreen({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Requests & Demand')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final saved = controller.savedRequests;
          final demand = controller.areaDemand;
          final isWide = MediaQuery.sizeOf(context).width >= 820;

          return RefreshIndicator(
            onRefresh: controller.refreshAll,
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 28 : 16,
                vertical: 20,
              ),
              children: [
                // Driver area-level demand section
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Area-Level Rider Demand',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const StatusBadge(
                      label: 'Privacy-safe',
                      tone: StatusTone.teal,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Aggregate counts only — no exact home addresses or personal details are exposed.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: CommuteColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                if (demand.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(18),
                      child: Text('No area demand requests recorded yet.'),
                    ),
                  )
                else
                  for (final d in demand) ...[
                    Card(
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: CommuteColors.indigoSoft,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.groups_rounded,
                            color: CommuteColors.indigo,
                          ),
                        ),
                        title: Text(
                          d.summaryText,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          '${d.pickupArea} • ${CommuteFormat.displayDay(d.travelDay)}',
                        ),
                        trailing: StatusBadge(
                          label: '${d.requestCount}',
                          tone: StatusTone.indigo,
                          compact: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                const SizedBox(height: 22),

                // Rider's saved unmatched requests
                const Text(
                  'My Saved Requests',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                if (saved.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(18),
                      child: Text(
                        'You have no saved unmatched requests yet. Use "Save My Request" when Make My Match finds no alternatives.',
                        style: TextStyle(color: CommuteColors.textSecondary),
                      ),
                    ),
                  )
                else
                  for (final req in saved) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${req.pickupArea} → ${req.dropStop}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                                const StatusBadge(
                                  label: 'Saved',
                                  tone: StatusTone.warning,
                                  compact: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${req.campusName} • ${CommuteFormat.rideTypeLabel(req.rideType)} • '
                              '${CommuteFormat.formatMinutes(req.preferredStartMinutes)}–${CommuteFormat.formatMinutes(req.preferredEndMinutes)}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: CommuteColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final d in req.travelDays)
                                  StatusBadge(
                                    label: CommuteFormat.shortDay(d),
                                    tone: StatusTone.neutral,
                                    compact: true,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}
