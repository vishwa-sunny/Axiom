import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../theme/commute_theme.dart';

/// Distinctive connected stop marker timeline used on ride cards and match views.
class RouteTimeline extends StatelessWidget {
  const RouteTimeline({
    super.key,
    required this.stops,
    this.highlightPickup,
    this.highlightDrop,
  });

  final List<RideStop> stops;
  final String? highlightPickup;
  final String? highlightDrop;

  @override
  Widget build(BuildContext context) {
    final sorted = [...stops]..sort((a, b) => a.stopOrder.compareTo(b.stopOrder));
    final normPickup = highlightPickup?.trim().toLowerCase();
    final normDrop = highlightDrop?.trim().toLowerCase();

    return Column(
      children: [
        for (var i = 0; i < sorted.length; i++)
          _RouteStopRow(
            stop: sorted[i],
            isFirst: i == 0,
            isLast: i == sorted.length - 1,
            isPickup: normPickup != null &&
                sorted[i].stopName.trim().toLowerCase() == normPickup,
            isDrop: normDrop != null &&
                sorted[i].stopName.trim().toLowerCase() == normDrop,
            isInsideSegment: _isInsideSegment(sorted, i, normPickup, normDrop),
          ),
      ],
    );
  }

  bool _isInsideSegment(
    List<RideStop> sorted,
    int index,
    String? pickup,
    String? drop,
  ) {
    if (pickup == null || drop == null) return false;
    final pIdx = sorted.indexWhere((s) => s.stopName.trim().toLowerCase() == pickup);
    final dIdx = sorted.indexWhere((s) => s.stopName.trim().toLowerCase() == drop);
    if (pIdx == -1 || dIdx == -1 || dIdx <= pIdx) return false;
    return index >= pIdx && index <= dIdx;
  }
}

class _RouteStopRow extends StatelessWidget {
  const _RouteStopRow({
    required this.stop,
    required this.isFirst,
    required this.isLast,
    required this.isPickup,
    required this.isDrop,
    required this.isInsideSegment,
  });

  final RideStop stop;
  final bool isFirst;
  final bool isLast;
  final bool isPickup;
  final bool isDrop;
  final bool isInsideSegment;

  @override
  Widget build(BuildContext context) {
    final markerColor = isPickup
        ? CommuteColors.teal
        : isDrop
        ? CommuteColors.amber
        : isInsideSegment
        ? CommuteColors.navy
        : CommuteColors.border;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 68,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                CommuteFormat.formatMinutes(stop.pickupMinutes),
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: (isPickup || isDrop) ? FontWeight.w700 : FontWeight.w500,
                  color: (isPickup || isDrop)
                      ? CommuteColors.navy
                      : CommuteColors.textMuted,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 20,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: 2.5,
                    color: isFirst
                        ? Colors.transparent
                        : (isInsideSegment && !isPickup)
                        ? CommuteColors.teal
                        : CommuteColors.border,
                  ),
                ),
                Container(
                  width: (isPickup || isDrop) ? 13 : 9,
                  height: (isPickup || isDrop) ? 13 : 9,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (isPickup || isDrop) ? markerColor : Colors.white,
                    border: Border.all(color: markerColor, width: 2.5),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2.5,
                    color: isLast
                        ? Colors.transparent
                        : (isInsideSegment && !isDrop)
                        ? CommuteColors.teal
                        : CommuteColors.border,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      stop.stopName,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: (isPickup || isDrop)
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: (isPickup || isDrop)
                            ? CommuteColors.textPrimary
                            : CommuteColors.textSecondary,
                      ),
                    ),
                  ),
                  if (isPickup) ...[
                    const SizedBox(width: 6),
                    _miniTag('Pickup', CommuteColors.mintSoft, const Color(0xFF0F766E)),
                  ] else if (isDrop) ...[
                    const SizedBox(width: 6),
                    _miniTag('Drop', CommuteColors.amberSoft, const Color(0xFFB45309)),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniTag(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}
