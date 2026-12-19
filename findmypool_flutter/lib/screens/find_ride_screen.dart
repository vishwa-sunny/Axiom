import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import 'match_results_screen.dart';

/// "Find a Ride" screen where a rider specifies campus, pickup, drop,
/// flexible pickup-time window, vehicle type, and recurring days.
class FindRideScreen extends StatefulWidget {
  const FindRideScreen({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  State<FindRideScreen> createState() => _FindRideScreenState();
}

class _FindRideScreenState extends State<FindRideScreen> {
  int? _lastCampusId;
  String? _pickupStop;
  String? _dropStop;
  int _startMinutes = 8 * 60; // 8:00 AM
  int _endMinutes = 8 * 60 + 20; // 8:20 AM
  RideType _rideType = RideType.car;
  bool _filterByCampus = true;
  final Set<String> _selectedDays = {'monday', 'wednesday'};
  String? _validationError;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncStopsIfCampusChanged();
  }

  void _syncStopsIfCampusChanged() {
    final campusId = widget.controller.selectedCampus?.id;
    if (campusId == null || campusId == _lastCampusId) return;
    _lastCampusId = campusId;
    final stops = widget.controller.stopsByCampus[campusId] ?? const [];
    if (stops.isEmpty) {
      _pickupStop = null;
      _dropStop = null;
      return;
    }
    final names = stops.map((s) => s.stopName).toList();
    _pickupStop = names.contains('Kompally') ? 'Kompally' : names.first;
    _dropStop = names.contains('Demo College') ? 'Demo College' : names.last;
  }

  Future<void> _pickTime({required bool isStart}) async {
    final initial = CommuteFormat.minutesToTimeOfDay(
      isStart ? _startMinutes : _endMinutes,
    );
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null) return;
    setState(() {
      final mins = CommuteFormat.timeOfDayToMinutes(picked);
      if (isStart) {
        _startMinutes = mins;
        if (_endMinutes < _startMinutes) {
          _endMinutes = (_startMinutes + 20).clamp(0, 1439);
        }
      } else {
        _endMinutes = mins;
      }
      _validationError = null;
    });
  }

  void _applyScenario(String preset) {
    final stops = widget.controller.currentCampusStops
        .map((s) => s.stopName)
        .toList();
    setState(() {
      _validationError = null;
      switch (preset) {
        case 'exact':
          // Exact + partial-route match against Meghana's ride
          _pickupStop = stops.contains('Kompally') ? 'Kompally' : stops.first;
          _dropStop =
              stops.contains('Demo College') ? 'Demo College' : stops.last;
          _startMinutes = 8 * 60;
          _endMinutes = 8 * 60 + 20;
          _rideType = RideType.car;
          _selectedDays
            ..clear()
            ..addAll(['monday', 'wednesday']);
          break;
        case 'alternative':
          // Outside 8:10 AM window -> triggers Make My Match for Arjun (8:15 AM)
          _pickupStop = stops.contains('Kompally') ? 'Kompally' : stops.first;
          _dropStop =
              stops.contains('Demo College') ? 'Demo College' : stops.last;
          _startMinutes = 8 * 60;
          _endMinutes = 8 * 60 + 10;
          _rideType = RideType.car;
          _selectedDays
            ..clear()
            ..addAll(['tuesday']);
          break;
        case 'nearby':
          // Suchitra -> Arjun passes nearby Alwal Cross at 8:25 AM
          _pickupStop = stops.contains('Suchitra') ? 'Suchitra' : stops.first;
          _dropStop =
              stops.contains('Demo College') ? 'Demo College' : stops.last;
          _startMinutes = 8 * 60 + 15;
          _endMinutes = 8 * 60 + 30;
          _rideType = RideType.car;
          _selectedDays
            ..clear()
            ..addAll(['tuesday']);
          break;
        case 'nomatch':
          // Late night Sunday -> no match & no alternative -> Save My Request
          _pickupStop = stops.contains('Bowenpally') ? 'Bowenpally' : stops.first;
          _dropStop =
              stops.contains('Demo College') ? 'Demo College' : stops.last;
          _startMinutes = 20 * 60;
          _endMinutes = 20 * 60 + 20;
          _rideType = RideType.car;
          _selectedDays
            ..clear()
            ..addAll(['sunday']);
          break;
      }
    });
  }

  Future<void> _submit() async {
    final campus = widget.controller.selectedCampus;
    if (campus?.id == null) {
      setState(() => _validationError = 'Please select a campus first.');
      return;
    }
    if (_pickupStop == null || _dropStop == null) {
      setState(
        () => _validationError = 'Please select both pickup and drop stops.',
      );
      return;
    }
    if (_pickupStop!.toLowerCase() == _dropStop!.toLowerCase()) {
      setState(
        () => _validationError = 'Pickup and drop stops cannot be the same.',
      );
      return;
    }
    if (_startMinutes > _endMinutes) {
      setState(
        () => _validationError =
            'Preferred start time must be before or equal to end time.',
      );
      return;
    }
    if (_selectedDays.isEmpty) {
      setState(
        () => _validationError = 'Select at least one recurring travel day.',
      );
      return;
    }

    setState(() => _validationError = null);

    try {
      await widget.controller.findRides(
        RideSearchQuery(
          campusId: campus!.id!,
          filterByCampus: _filterByCampus,
          pickupStop: _pickupStop!,
          dropStop: _dropStop!,
          preferredStartMinutes: _startMinutes,
          preferredEndMinutes: _endMinutes,
          rideType: _rideType,
          travelDays: _selectedDays.toList(),
          alternativeWindowMinutes: 15,
        ),
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MatchResultsScreen(controller: widget.controller),
        ),
      );
    } catch (e) {
      setState(() => _validationError = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        _syncStopsIfCampusChanged();
        final campuses = widget.controller.campuses;
        final campus = widget.controller.selectedCampus;
        final stops = widget.controller.currentCampusStops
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
              'Find a Ride',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: CommuteColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Search with flexible pickup times, partial route overlap, and recurring days.',
              style: TextStyle(
                fontSize: 13.5,
                color: CommuteColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14),

            // Demo scenario shortcuts for quick jury walkthrough
            const Text(
              'Quick Demo Scenarios',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: CommuteColors.textMuted,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  label: const Text('Exact / Partial Match'),
                  onPressed: () => _applyScenario('exact'),
                ),
                ActionChip(
                  label: const Text('Time Alternative (Make My Match)'),
                  onPressed: () => _applyScenario('alternative'),
                ),
                ActionChip(
                  label: const Text('Nearby Sample Stop'),
                  onPressed: () => _applyScenario('nearby'),
                ),
                ActionChip(
                  label: const Text('No Match → Save'),
                  onPressed: () => _applyScenario('nomatch'),
                ),
              ],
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
                        for (final c in campuses)
                          DropdownMenuItem(value: c.id, child: Text(c.name)),
                      ],
                      onChanged: (id) async {
                        final match = campuses.where((c) => c.id == id);
                        if (match.isNotEmpty) {
                          await widget.controller.selectCampus(match.first);
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Match only within selected campus',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      value: _filterByCampus,
                      onChanged: (v) => setState(() => _filterByCampus = v),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue:
                          stops.contains(_pickupStop) ? _pickupStop : null,
                      decoration: const InputDecoration(
                        labelText: 'Pickup stop (sample stop)',
                        prefixIcon: Icon(
                          Icons.radio_button_checked_rounded,
                          color: CommuteColors.teal,
                        ),
                      ),
                      items: [
                        for (final name in stops)
                          DropdownMenuItem(value: name, child: Text(name)),
                      ],
                      onChanged: (v) => setState(() {
                        _pickupStop = v;
                        _validationError = null;
                      }),
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue:
                          stops.contains(_dropStop) ? _dropStop : null,
                      decoration: const InputDecoration(
                        labelText: 'Drop stop',
                        prefixIcon: Icon(
                          Icons.location_on_rounded,
                          color: CommuteColors.amber,
                        ),
                      ),
                      items: [
                        for (final name in stops)
                          DropdownMenuItem(value: name, child: Text(name)),
                      ],
                      onChanged: (v) => setState(() {
                        _dropStop = v;
                        _validationError = null;
                      }),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Preferred Pickup-Time Window (illustrative)',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _pickTime(isStart: true),
                            icon: const Icon(Icons.schedule_rounded, size: 18),
                            label: Text(
                              'From ${CommuteFormat.formatMinutes(_startMinutes)}',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _pickTime(isStart: false),
                            icon: const Icon(Icons.schedule_rounded, size: 18),
                            label: Text(
                              'To ${CommuteFormat.formatMinutes(_endMinutes)}',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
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
                      onSelectionChanged: (set) =>
                          setState(() => _rideType = set.first),
                    ),
                    const SizedBox(height: 18),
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
                                _validationError = null;
                              });
                            },
                          ),
                      ],
                    ),
                    if (_validationError != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CommuteColors.coralSoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.error_outline_rounded,
                              color: CommuteColors.coral,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _validationError!,
                                style: const TextStyle(
                                  color: CommuteColors.coral,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: widget.controller.isBusy ? null : _submit,
                        icon: widget.controller.isBusy
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.search_rounded),
                        label: Text(
                          widget.controller.isBusy
                              ? 'Searching...'
                              : 'Find Matching Rides',
                        ),
                      ),
                    ),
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
