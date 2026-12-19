import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/route_timeline.dart';
import '../widgets/status_badge.dart';
import 'saved_requests_screen.dart';

/// Combined **My Rides & Requests** screen:
/// - Rider tab: Sent ride requests (`Pending`, `Confirmed`, `Declined`, `Completed`)
///   + demo completion confirmation button.
/// - Driver tab: Incoming requests (Accept / Decline with per-day seat updates)
///   + driver's posted rides + link to area-level demand.
class MyRidesScreen extends StatefulWidget {
  const MyRidesScreen({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen> {
  Future<void> _respond(int requestId, bool accept) async {
    try {
      await widget.controller.respondToRequest(
        requestId: requestId,
        accept: accept,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            accept
                ? 'Request accepted! Seat count updated for that day.'
                : 'Request declined.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_friendlyError(e))),
      );
    }
  }

  Future<void> _markCompleted(int requestId) async {
    try {
      final updated = await widget.controller.markRideCompleted(requestId);
      if (!mounted) return;
      final message = updated.status == RideRequestStatus.completed
          ? 'Both participants confirmed! +10 demo Commute Points awarded.'
          : 'Completion saved! Switch to the other participant to confirm and unlock points.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_friendlyError(e))),
      );
    }
  }

  String _friendlyError(Object e) {
    if (e is CommuteException) return e.message;
    return e.toString().replaceFirst('Exception: ', '');
  }

  StatusTone _statusTone(RideRequestStatus status) => switch (status) {
    RideRequestStatus.pending => StatusTone.warning,
    RideRequestStatus.confirmed => StatusTone.success,
    RideRequestStatus.declined => StatusTone.danger,
    RideRequestStatus.completed => StatusTone.teal,
  };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final profile = widget.controller.activeProfile;
        final isDriverMode = profile?.roleMode == UserRoleMode.driver;
        final isWide = MediaQuery.sizeOf(context).width >= 820;

        return DefaultTabController(
          length: 2,
          initialIndex: isDriverMode ? 1 : 0,
          child: Column(
            children: [
              Container(
                color: CommuteColors.surface,
                child: const TabBar(
                  labelColor: CommuteColors.navy,
                  indicatorColor: CommuteColors.teal,
                  tabs: [
                    Tab(text: 'Rider Requests'),
                    Tab(text: 'Driver & My Rides'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // Tab 1: Rider Requests
                    RefreshIndicator(
                      onRefresh: widget.controller.refreshAll,
                      child: ListView(
                        padding: EdgeInsets.symmetric(
                          horizontal: isWide ? 28 : 16,
                          vertical: 18,
                        ),
                        children: [
                          Text(
                            'My Ride Requests (${profile?.displayName ?? ''})',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (widget.controller.riderRequests.isEmpty)
                            const Card(
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Text(
                                  'You have not requested any rides yet with this demo profile.',
                                  style: TextStyle(
                                    color: CommuteColors.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          else
                            for (final req in widget.controller.riderRequests) ...[
                              _RequestCard(
                                request: req,
                                isDriverView: false,
                                tone: _statusTone(req.status),
                                isBusy: widget.controller.isBusy,
                                onAccept: null,
                                onDecline: null,
                                onMarkComplete: () => _markCompleted(req.id!),
                              ),
                              const SizedBox(height: 12),
                            ],
                        ],
                      ),
                    ),

                    // Tab 2: Driver Incoming Requests + My Offered Rides
                    RefreshIndicator(
                      onRefresh: widget.controller.refreshAll,
                      child: ListView(
                        padding: EdgeInsets.symmetric(
                          horizontal: isWide ? 28 : 16,
                          vertical: 18,
                        ),
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Incoming Requests',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => SavedRequestsScreen(
                                        controller: widget.controller,
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.groups_outlined, size: 18),
                                label: const Text('Area Demand'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (widget.controller.driverIncomingRequests.isEmpty)
                            const Card(
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Text(
                                  'No incoming ride requests for this demo profile yet.',
                                  style: TextStyle(
                                    color: CommuteColors.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          else
                            for (final req
                                in widget.controller.driverIncomingRequests) ...[
                              _RequestCard(
                                request: req,
                                isDriverView: true,
                                tone: _statusTone(req.status),
                                isBusy: widget.controller.isBusy,
                                onAccept: () => _respond(req.id!, true),
                                onDecline: () => _respond(req.id!, false),
                                onMarkComplete: () => _markCompleted(req.id!),
                              ),
                              const SizedBox(height: 12),
                            ],
                          const SizedBox(height: 20),
                          const Text(
                            'My Posted Rides',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (widget.controller.driverRides.isEmpty)
                            const Card(
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Text(
                                  'No rides posted by this demo profile yet. Use Offer a Ride to add one.',
                                  style: TextStyle(
                                    color: CommuteColors.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          else
                            for (final r in widget.controller.driverRides) ...[
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            CommuteFormat.rideTypeIcon(
                                              r.ride.rideType,
                                            ),
                                            color: CommuteColors.navy,
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              '${CommuteFormat.rideTypeLabel(r.ride.rideType)} • ${r.ride.campusName}',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                          StatusBadge(
                                            label:
                                                '${r.ride.totalSeats} seats/day',
                                            tone: StatusTone.info,
                                            compact: true,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      RouteTimeline(stops: r.stops),
                                      const SizedBox(height: 10),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: [
                                          for (final day in r.ride.recurringDays)
                                            StatusBadge(
                                              label:
                                                  '${CommuteFormat.shortDay(day)}: ${r.availableSeatsByDay[day] ?? 0}/${r.ride.totalSeats} open',
                                              tone: (r.availableSeatsByDay[day] ??
                                                          0) >
                                                      0
                                                  ? StatusTone.teal
                                                  : StatusTone.danger,
                                              compact: true,
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.request,
    required this.isDriverView,
    required this.tone,
    required this.isBusy,
    required this.onAccept,
    required this.onDecline,
    required this.onMarkComplete,
  });

  final RideRequest request;
  final bool isDriverView;
  final StatusTone tone;
  final bool isBusy;
  final VoidCallback? onAccept;
  final VoidCallback? onDecline;
  final VoidCallback onMarkComplete;

  @override
  Widget build(BuildContext context) {
    final iMarked = isDriverView
        ? request.driverMarkedComplete
        : request.riderMarkedComplete;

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
                    isDriverView
                        ? 'Rider: ${request.riderName} (Demo)'
                        : 'Driver: ${request.driverName} (Demo)',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15.5,
                    ),
                  ),
                ),
                StatusBadge(
                  label: CommuteFormat.statusLabel(request.status),
                  tone: tone,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${request.pickupStop} → ${request.dropStop} • '
              '${CommuteFormat.formatMinutes(request.pickupMinutes)}',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
                color: CommuteColors.navy,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${CommuteFormat.displayDay(request.travelDay)} (${request.tripDate}) • '
              '${CommuteFormat.rideTypeLabel(request.rideType)}',
              style: const TextStyle(
                fontSize: 12.5,
                color: CommuteColors.textSecondary,
              ),
            ),
            if (request.isAlternative && request.alternativeNote != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: CommuteColors.amberSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Make My Match alternative: ${request.alternativeNote}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF78350F),
                  ),
                ),
              ),
            ],
            if (isDriverView && request.status == RideRequestStatus.pending) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: isBusy ? null : onDecline,
                      icon: const Icon(
                        Icons.close_rounded,
                        color: CommuteColors.coral,
                        size: 18,
                      ),
                      label: const Text('Decline'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: isBusy ? null : onAccept,
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const Text('Accept'),
                    ),
                  ),
                ],
              ),
            ],
            if (request.status == RideRequestStatus.confirmed ||
                request.status == RideRequestStatus.completed) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  StatusBadge(
                    label: request.driverMarkedComplete
                        ? 'Driver done ✓'
                        : 'Driver awaiting',
                    tone: request.driverMarkedComplete
                        ? StatusTone.success
                        : StatusTone.neutral,
                    compact: true,
                  ),
                  StatusBadge(
                    label: request.riderMarkedComplete
                        ? 'Rider done ✓'
                        : 'Rider awaiting',
                    tone: request.riderMarkedComplete
                        ? StatusTone.success
                        : StatusTone.neutral,
                    compact: true,
                  ),
                  if (request.pointsAwarded)
                    const StatusBadge(
                      label: '+10 pts awarded (demo)',
                      tone: StatusTone.teal,
                      compact: true,
                    ),
                ],
              ),
              if (request.status == RideRequestStatus.confirmed) ...[
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: isBusy || iMarked ? null : onMarkComplete,
                    icon: Icon(
                      iMarked
                          ? Icons.hourglass_bottom_rounded
                          : Icons.task_alt_rounded,
                      size: 18,
                    ),
                    label: Text(
                      iMarked
                          ? 'Waiting for other participant'
                          : 'Mark ride completed (demo)',
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
