import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../theme/commute_theme.dart';
import 'route_timeline.dart';
import 'status_badge.dart';

/// Displays an exact match or a Make My Match alternative with:
/// - Driver demo profile name (never "verified")
/// - Connected route timeline showing pickup & drop stops
/// - Matching / unmatched day chips and per-day seat availability
/// - Truthful "Why this ride?" explanation bullets
/// - For alternatives: prominent "What would change" box
/// - Explicit day selector + Request Ride action
class MatchCard extends StatefulWidget {
  const MatchCard({
    super.key,
    required this.match,
    required this.onRequestDay,
    this.isSubmitting = false,
  });

  final MatchResult match;
  final Future<void> Function(String travelDay) onRequestDay;
  final bool isSubmitting;

  @override
  State<MatchCard> createState() => _MatchCardState();
}

class _MatchCardState extends State<MatchCard> {
  String? _selectedDay;
  bool _showRoute = false;

  @override
  void initState() {
    super.initState();
    _syncDefaultDay();
  }

  @override
  void didUpdateWidget(covariant MatchCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.match.ride.ride.id != widget.match.ride.ride.id ||
        !widget.match.matchingDays.contains(_selectedDay)) {
      _syncDefaultDay();
    }
  }

  void _syncDefaultDay() {
    _selectedDay = widget.match.matchingDays.isNotEmpty
        ? widget.match.matchingDays.first
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.match;
    final ride = m.ride.ride;
    final isAlt = m.kind == MatchKind.alternative;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: isAlt
                      ? CommuteColors.amberSoft
                      : CommuteColors.mintSoft,
                  child: Text(
                    ride.driverName.isNotEmpty
                        ? ride.driverName.substring(0, 1).toUpperCase()
                        : 'D',
                    style: TextStyle(
                      color: isAlt
                          ? const Color(0xFFB45309)
                          : const Color(0xFF0F766E),
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            ride.driverName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: CommuteColors.textPrimary,
                            ),
                          ),
                          const StatusBadge(
                            label: 'Demo profile',
                            tone: StatusTone.neutral,
                            compact: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(
                            CommuteFormat.rideTypeIcon(ride.rideType),
                            size: 15,
                            color: CommuteColors.textMuted,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${CommuteFormat.rideTypeLabel(ride.rideType)} • ${ride.campusName}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: CommuteColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  label: isAlt ? 'Alternative suggested' : 'Available',
                  tone: isAlt ? StatusTone.warning : StatusTone.success,
                  icon: isAlt
                      ? Icons.auto_awesome_rounded
                      : Icons.check_circle_outline_rounded,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: CommuteColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.radio_button_checked_rounded,
                              size: 15,
                              color: CommuteColors.teal,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '${m.pickupStop} → ${m.dropStop}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: CommuteColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Illustrative pickup: ${CommuteFormat.formatMinutes(m.pickupMinutes)}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: CommuteColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => setState(() => _showRoute = !_showRoute),
                    icon: Icon(
                      _showRoute
                          ? Icons.expand_less_rounded
                          : Icons.alt_route_rounded,
                      size: 16,
                    ),
                    label: Text(_showRoute ? 'Hide' : 'Route'),
                  ),
                ],
              ),
            ),
            if (_showRoute) ...[
              const SizedBox(height: 12),
              RouteTimeline(
                stops: m.ride.stops,
                highlightPickup: m.pickupStop,
                highlightDrop: m.dropStop,
              ),
            ],
            if (isAlt && m.adjustmentNotes.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: CommuteColors.amberSoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: CommuteColors.amber.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.swap_horiz_rounded,
                          size: 16,
                          color: Color(0xFFB45309),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'What would need to change',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                            color: Color(0xFF92400E),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    for (final note in m.adjustmentNotes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text(
                          '• $note',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF78350F),
                            height: 1.35,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            // "Why this ride?" explanation card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDFA),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: CommuteColors.teal.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 16,
                        color: Color(0xFF0F766E),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Why this ride?',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                          color: Color(0xFF0F766E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  for (final line in m.explanations)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '• ',
                            style: TextStyle(
                              color: Color(0xFF0F766E),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              line,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFF134E4A),
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Choose a travel day to request:',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: CommuteColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final day in m.matchingDays)
                  ChoiceChip(
                    label: Text(
                      '${CommuteFormat.shortDay(day)} • ${m.availableSeatsByDay[day] ?? 0} seat${(m.availableSeatsByDay[day] ?? 0) == 1 ? '' : 's'}',
                    ),
                    selected: _selectedDay == day,
                    onSelected: (_) => setState(() => _selectedDay = day),
                    selectedColor: CommuteColors.mintSoft,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: _selectedDay == day
                          ? const Color(0xFF0F766E)
                          : CommuteColors.textPrimary,
                      fontSize: 12.5,
                    ),
                  ),
                for (final unmatched in m.unmatchedDays)
                  Chip(
                    label: Text(
                      '${CommuteFormat.shortDay(unmatched)} • No match',
                      style: const TextStyle(
                        fontSize: 12,
                        color: CommuteColors.textMuted,
                      ),
                    ),
                    backgroundColor: CommuteColors.surfaceSubtle,
                    side: BorderSide.none,
                  ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: isAlt
                    ? FilledButton.styleFrom(
                        backgroundColor: CommuteColors.navy,
                        foregroundColor: Colors.white,
                      )
                    : null,
                onPressed: widget.isSubmitting || _selectedDay == null
                    ? null
                    : () => widget.onRequestDay(_selectedDay!),
                icon: Icon(
                  isAlt ? Icons.thumb_up_alt_outlined : Icons.send_rounded,
                  size: 18,
                ),
                label: Text(
                  _selectedDay == null
                      ? 'Select a day'
                      : isAlt
                      ? 'Consider & Request ${CommuteFormat.displayDay(_selectedDay!)}'
                      : 'Request Ride for ${CommuteFormat.displayDay(_selectedDay!)}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
