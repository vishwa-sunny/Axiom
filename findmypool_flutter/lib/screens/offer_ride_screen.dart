import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/status_badge.dart';

class _DraftStop {
  _DraftStop({required this.stopName, required this.pickupMinutes});

  String stopName;
  int pickupMinutes;
}

/// "Offer a Ride" screen where a driver enters vehicle type, ordered route stops
/// with illustrative pickup times, available seat count, recurring days, reviews
/// the summary, and submits to Serverpod.
class OfferRideScreen extends StatefulWidget {
  const OfferRideScreen({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  State<OfferRideScreen> createState() => _OfferRideScreenState();
}

class _OfferRideScreenState extends State<OfferRideScreen> {
  int? _lastCampusId;
  RideType _rideType = RideType.car;
  int _totalSeats = 2;
  final Set<String> _selectedDays = {'monday', 'wednesday', 'friday'};
  final List<_DraftStop> _stops = [];
  final TextEditingController _notesController = TextEditingController();
  String? _errorMessage;
  bool _showReview = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _syncDefaultStops() {
    final campusId = widget.controller.selectedCampus?.id;
    if (campusId == null || campusId == _lastCampusId) return;
    _lastCampusId = campusId;
    final available = widget.controller.stopsByCampus[campusId] ?? const [];
    _stops.clear();
    if (available.length >= 2) {
      final names = available.map((s) => s.stopName).toList();
      if (names.contains('Medchal') &&
          names.contains('Kompally') &&
          names.contains('Demo College')) {
        _stops.addAll([
          _DraftStop(stopName: 'Medchal', pickupMinutes: 7 * 60 + 50),
          _DraftStop(stopName: 'Kompally', pickupMinutes: 8 * 60 + 10),
          _DraftStop(stopName: 'Demo College', pickupMinutes: 8 * 60 + 40),
        ]);
      } else {
        _stops.addAll([
          _DraftStop(stopName: names.first, pickupMinutes: 8 * 60),
          _DraftStop(stopName: names.last, pickupMinutes: 8 * 60 + 35),
        ]);
      }
    }
  }

  void _addStop() {
    final names = widget.controller.currentCampusStops
        .map((s) => s.stopName)
        .toList();
    final unused = names.where(
      (n) => !_stops.any((s) => s.stopName == n),
    );
    final nextName = unused.isNotEmpty
        ? unused.first
        : (names.isNotEmpty ? names.first : 'New Stop');
    final nextTime = _stops.isNotEmpty
        ? (_stops.last.pickupMinutes + 12).clamp(0, 1439)
        : 8 * 60;
    setState(() {
      _stops.add(_DraftStop(stopName: nextName, pickupMinutes: nextTime));
      _errorMessage = null;
    });
  }

  void _removeStop(int index) {
    if (_stops.length <= 2) {
      setState(() => _errorMessage = 'A ride must have at least 2 stops.');
      return;
    }
    setState(() {
      _stops.removeAt(index);
      _errorMessage = null;
    });
  }

  Future<void> _pickStopTime(int index) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: CommuteFormat.minutesToTimeOfDay(_stops[index].pickupMinutes),
    );
    if (picked == null) return;
    setState(() {
      _stops[index].pickupMinutes = CommuteFormat.timeOfDayToMinutes(picked);
      _errorMessage = null;
    });
  }

  String? _validate() {
    final maxSeats = _rideType == RideType.bike ? 2 : 6;
    if (_totalSeats < 1 || _totalSeats > maxSeats) {
      return _rideType == RideType.bike
          ? 'Bike rides must offer 1 or 2 seats.'
          : 'Car rides must offer between 1 and 6 seats.';
    }
    if (_selectedDays.isEmpty) {
      return 'Select at least one recurring travel day.';
    }
    if (_stops.length < 2) {
      return 'Add at least a pickup stop and a drop stop.';
    }
    final seen = <String>{};
    for (var i = 0; i < _stops.length; i++) {
      final s = _stops[i];
      if (!seen.add(s.stopName.trim().toLowerCase())) {
        return 'Duplicate stop "${s.stopName}". Each stop must be unique.';
      }
      if (i > 0 && s.pickupMinutes <= _stops[i - 1].pickupMinutes) {
        return 'Pickup time at "${s.stopName}" must be later than "${_stops[i - 1].stopName}".';
      }
    }
    return null;
  }

  Future<void> _publishRide() async {
    final profile = widget.controller.activeProfile;
    final campus = widget.controller.selectedCampus;
    if (profile?.id == null || campus?.id == null) {
      setState(() => _errorMessage = 'Select a demo profile and campus first.');
      return;
    }
    final validation = _validate();
    if (validation != null) {
      setState(() => _errorMessage = validation);
      return;
    }

    try {
      await widget.controller.offerRide(
        OfferRideInput(
          driverProfileId: profile!.id!,
          campusId: campus!.id!,
          rideType: _rideType,
          totalSeats: _totalSeats,
          recurringDays: _selectedDays.toList(),
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
          stops: [
            for (final s in _stops)
              RideStopInput(
                stopName: s.stopName,
                pickupMinutes: s.pickupMinutes,
              ),
          ],
        ),
      );
      if (!mounted) return;
      setState(() {
        _showReview = false;
        _errorMessage = null;
        _notesController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ride posted to Serverpod! Visible in My Rides.'),
        ),
      );
      widget.controller.setTab(3);
    } catch (e) {
      setState(() {
        _errorMessage = e is CommuteException ? e.message : e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        _syncDefaultStops();
        final profile = widget.controller.activeProfile;
        final campus = widget.controller.selectedCampus;
        final stopChoices = widget.controller.currentCampusStops
            .map((s) => s.stopName)
            .toList();
        final isWide = MediaQuery.sizeOf(context).width >= 820;

        return ListView(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 28 : 16,
            vertical: 20,
          ),
          children: [
            const Text(
              'Offer a Ride',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: CommuteColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Posting as ${profile?.displayName ?? 'Demo Driver'} (Demo profile) • ${campus?.name ?? ''}',
              style: const TextStyle(
                fontSize: 13.5,
                color: CommuteColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<int>(
                      initialValue: campus?.id,
                      decoration: const InputDecoration(
                        labelText: 'College / Campus',
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                      items: [
                        for (final c in widget.controller.campuses)
                          DropdownMenuItem(value: c.id, child: Text(c.name)),
                      ],
                      onChanged: (id) async {
                        final match = widget.controller.campuses
                            .where((c) => c.id == id);
                        if (match.isNotEmpty) {
                          await widget.controller.selectCampus(match.first);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Ride Type',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SegmentedButton<RideType>(
                      segments: const [
                        ButtonSegment(
                          value: RideType.car,
                          icon: Icon(Icons.directions_car_rounded),
                          label: Text('Car'),
                        ),
                        ButtonSegment(
                          value: RideType.bike,
                          icon: Icon(Icons.two_wheeler_rounded),
                          label: Text('Bike'),
                        ),
                      ],
                      selected: {_rideType},
                      onSelectionChanged: (set) {
                        setState(() {
                          _rideType = set.first;
                          if (_rideType == RideType.bike && _totalSeats > 2) {
                            _totalSeats = 1;
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Available Seats per Day',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        IconButton.outlined(
                          onPressed: _totalSeats > 1
                              ? () => setState(() => _totalSeats--)
                              : null,
                          icon: const Icon(Icons.remove_rounded),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text(
                            '$_totalSeats',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        IconButton.outlined(
                          onPressed: _totalSeats <
                                  (_rideType == RideType.bike ? 2 : 6)
                              ? () => setState(() => _totalSeats++)
                              : null,
                          icon: const Icon(Icons.add_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Ordered Route Stops (illustrative times)',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: _addStop,
                          icon: const Icon(Icons.add_location_alt_outlined),
                          label: const Text('Add Stop'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    for (var i = 0; i < _stops.length; i++) ...[
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: i == 0
                                ? CommuteColors.teal
                                : i == _stops.length - 1
                                ? CommuteColors.amber
                                : CommuteColors.navy,
                            child: Text(
                              '${i + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: DropdownButtonFormField<String>(
                              initialValue: stopChoices
                                      .contains(_stops[i].stopName)
                                  ? _stops[i].stopName
                                  : null,
                              decoration: InputDecoration(
                                labelText: i == 0
                                    ? 'Start'
                                    : i == _stops.length - 1
                                    ? 'Destination'
                                    : 'Stop ${i + 1}',
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                              ),
                              items: [
                                for (final name in stopChoices)
                                  DropdownMenuItem(
                                    value: name,
                                    child: Text(
                                      name,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                              ],
                              onChanged: (v) {
                                if (v != null) {
                                  setState(() => _stops[i].stopName = v);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 12,
                              ),
                            ),
                            onPressed: () => _pickStopTime(i),
                            child: Text(
                              CommuteFormat.formatMinutes(
                                _stops[i].pickupMinutes,
                              ),
                              style: const TextStyle(fontSize: 12.5),
                            ),
                          ),
                          IconButton(
                            onPressed: () => _removeStop(i),
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: CommuteColors.coral,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 12),
                    const Text(
                      'Recurring Travel Days',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final day in CommuteFormat.allDays)
                          FilterChip(
                            label: Text(CommuteFormat.shortDay(day)),
                            selected: _selectedDays.contains(day),
                            selectedColor: CommuteColors.mintSoft,
                            onSelected: (selected) {
                              setState(() {
                                if (selected) {
                                  _selectedDays.add(day);
                                } else {
                                  _selectedDays.remove(day);
                                }
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _notesController,
                      decoration: const InputDecoration(
                        labelText: 'Optional note (no personal addresses)',
                        hintText: 'e.g. Morning campus commute',
                      ),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CommuteColors.coralSoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            color: CommuteColors.coral,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              final v = _validate();
                              setState(() {
                                _errorMessage = v;
                                if (v == null) _showReview = !_showReview;
                              });
                            },
                            child: Text(
                              _showReview ? 'Hide Review' : 'Review Ride Details',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed:
                                widget.controller.isBusy ? null : _publishRide,
                            icon: const Icon(Icons.publish_rounded, size: 18),
                            label: const Text('Post Ride'),
                          ),
                        ),
                      ],
                    ),
                    if (_showReview) ...[
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: CommuteColors.mintSoft.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: CommuteColors.teal.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                StatusBadge(
                                  label: 'Review before posting',
                                  tone: StatusTone.teal,
                                  compact: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${CommuteFormat.rideTypeLabel(_rideType)} • $_totalSeats seat(s) per day',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _stops
                                  .map(
                                    (s) =>
                                        '${s.stopName} (${CommuteFormat.formatMinutes(s.pickupMinutes)})',
                                  )
                                  .join(' → '),
                              style: const TextStyle(fontSize: 12.5),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Days: ${_selectedDays.map(CommuteFormat.displayDay).join(', ')}',
                              style: const TextStyle(fontSize: 12.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
