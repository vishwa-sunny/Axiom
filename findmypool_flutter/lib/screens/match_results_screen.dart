import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/match_card.dart';
import '../widgets/status_badge.dart';
import 'saved_requests_screen.dart';

/// Displays Exact Match results, the signature **"Make My Match"** button and
/// alternatives view, and **"Save My Request"** when no ride or alternative exists.
class MatchResultsScreen extends StatefulWidget {
  const MatchResultsScreen({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  State<MatchResultsScreen> createState() => _MatchResultsScreenState();
}

class _MatchResultsScreenState extends State<MatchResultsScreen> {
  bool _savingUnmatched = false;
  bool _savedSuccess = false;

  Future<void> _requestRide(MatchResult match, String travelDay) async {
    try {
      await widget.controller.requestRide(match: match, travelDay: travelDay);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Request sent to ${match.ride.ride.driverName} for ${CommuteFormat.displayDay(travelDay)} (Pending approval).',
          ),
        ),
      );
      Navigator.of(context).pop();
      widget.controller.setTab(3); // Go to My Rides & Requests
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_friendlyError(e))),
      );
    }
  }

  Future<void> _saveUnmatched() async {
    setState(() => _savingUnmatched = true);
    try {
      await widget.controller.saveCurrentUnmatchedRequest();
      if (!mounted) return;
      setState(() => _savedSuccess = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Request saved! Drivers can now see aggregate demand for your area.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_friendlyError(e))),
      );
    } finally {
      if (mounted) setState(() => _savingUnmatched = false);
    }
  }

  String _friendlyError(Object e) {
    if (e is CommuteException) return e.message;
    return e.toString().replaceFirst('Exception: ', '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Match Results')),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final query = widget.controller.lastQuery;
          final search = widget.controller.searchResponse;
          final altResp = widget.controller.makeMyMatchResponse;
          final hasRequestedAlt = widget.controller.hasRequestedMakeMyMatch;
          final isWide = MediaQuery.sizeOf(context).width >= 820;

          if (query == null || search == null) {
            return const Center(
              child: Text('Run a search from Find a Ride to view matches.'),
            );
          }

          return ListView(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 28 : 16,
              vertical: 20,
            ),
            children: [
              // Summary of search criteria
              Card(
                color: CommuteColors.navyDeep,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${query.pickupStop} → ${query.dropStop}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          StatusBadge(
                            label:
                                '${CommuteFormat.formatMinutes(query.preferredStartMinutes)}–${CommuteFormat.formatMinutes(query.preferredEndMinutes)}',
                            tone: StatusTone.teal,
                            icon: Icons.schedule_rounded,
                            compact: true,
                          ),
                          StatusBadge(
                            label: CommuteFormat.rideTypeLabel(query.rideType),
                            tone: StatusTone.info,
                            icon: CommuteFormat.rideTypeIcon(query.rideType),
                            compact: true,
                          ),
                          for (final d in query.travelDays)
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
              const SizedBox(height: 18),

              // Exact Matches section
              if (search.hasExactMatches) ...[
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Exact Matches',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    StatusBadge(
                      label: '${search.exactMatches.length} found',
                      tone: StatusTone.success,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                for (final match in search.exactMatches) ...[
                  MatchCard(
                    match: match,
                    isSubmitting: widget.controller.isBusy,
                    onRequestDay: (day) => _requestRide(match, day),
                  ),
                  const SizedBox(height: 14),
                ],
                if (search.alternativeCount > 0 && !hasRequestedAlt)
                  OutlinedButton.icon(
                    onPressed: widget.controller.isBusy
                        ? null
                        : widget.controller.runMakeMyMatch,
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: Text(
                      'Also explore ${search.alternativeCount} Make My Match alternative${search.alternativeCount == 1 ? '' : 's'}',
                    ),
                  ),
              ] else ...[
                // No exact match card + prominent Make My Match button
                Card(
                  color: CommuteColors.amberSoft,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: CommuteColors.amber.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              color: Color(0xFFB45309),
                              size: 26,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'No exact ride found. Let’s explore alternatives.',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  color: Color(0xFF78350F),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Commute IQ will never silently change your preferences. '
                          'Tap below to look up to ±15 minutes outside your time window '
                          'or at predefined nearby sample stops.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF92400E),
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: CommuteColors.navy,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                            onPressed: widget.controller.isBusy
                                ? null
                                : widget.controller.runMakeMyMatch,
                            icon: const Icon(Icons.auto_awesome_rounded),
                            label: const Text('Make My Match'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              // Make My Match Alternatives section
              if (hasRequestedAlt && altResp != null) ...[
                const SizedBox(height: 22),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Make My Match Alternatives',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    StatusBadge(
                      label: altResp.hasAlternatives
                          ? 'Alternative suggested'
                          : 'No match',
                      tone: altResp.hasAlternatives
                          ? StatusTone.warning
                          : StatusTone.danger,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (altResp.hasAlternatives) ...[
                  for (final alt in altResp.alternatives) ...[
                    MatchCard(
                      match: alt,
                      isSubmitting: widget.controller.isBusy,
                      onRequestDay: (day) => _requestRide(alt, day),
                    ),
                    const SizedBox(height: 14),
                  ],
                ] else ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.event_busy_rounded,
                            size: 38,
                            color: CommuteColors.coral,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'No suitable ride is available right now.',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Save your general area request so drivers can see demand for your corridor and travel days. Your exact address is never stored.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              color: CommuteColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          if (_savedSuccess)
                            Column(
                              children: [
                                const StatusBadge(
                                  label: 'Request saved!',
                                  tone: StatusTone.success,
                                  icon: Icons.bookmark_added_rounded,
                                ),
                                const SizedBox(height: 10),
                                OutlinedButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => SavedRequestsScreen(
                                          controller: widget.controller,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text('View Saved Requests'),
                                ),
                              ],
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: _savingUnmatched
                                    ? null
                                    : _saveUnmatched,
                                icon: _savingUnmatched
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Icon(Icons.bookmark_add_rounded),
                                label: const Text('Save My Request'),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}
