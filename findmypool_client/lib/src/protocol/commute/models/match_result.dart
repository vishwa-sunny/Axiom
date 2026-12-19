/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:findmypool_client/src/protocol/protocol.dart' as _i0xf3kg4;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../commute/models/match_kind.dart' as _i7rnrfkh;
import '../../commute/models/ride_with_stops.dart' as _ic737w0u;

abstract class MatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchResult._({
    required this.kind,
    required this.ride,
    required this.pickupStop,
    required this.dropStop,
    required this.pickupMinutes,
    required this.matchingDays,
    required this.unmatchedDays,
    required this.availableSeatsByDay,
    required this.explanations,
    required this.adjustmentNotes,
    bool? usesNearbyStop,
    required this.requestedOriginalPickup,
    int? minutesDelta,
  }) : usesNearbyStop = usesNearbyStop ?? false,
       minutesDelta = minutesDelta ?? 0;

  factory MatchResult({
    required _i7rnrfkh.MatchKind kind,
    required _ic737w0u.RideWithStops ride,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required List<String> matchingDays,
    required List<String> unmatchedDays,
    required Map<String, int> availableSeatsByDay,
    required List<String> explanations,
    required List<String> adjustmentNotes,
    bool? usesNearbyStop,
    required String requestedOriginalPickup,
    int? minutesDelta,
  }) = _MatchResultImpl;

  factory MatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchResult(
      kind: _i7rnrfkh.MatchKind.fromJson((jsonSerialization['kind'] as String)),
      ride: _i0xf3kg4.Protocol().deserialize<_ic737w0u.RideWithStops>(
        jsonSerialization['ride'],
      ),
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int,
      matchingDays: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['matchingDays'],
      ),
      unmatchedDays: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['unmatchedDays'],
      ),
      availableSeatsByDay: _i0xf3kg4.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['availableSeatsByDay'],
      ),
      explanations: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['explanations'],
      ),
      adjustmentNotes: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['adjustmentNotes'],
      ),
      usesNearbyStop: jsonSerialization['usesNearbyStop'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['usesNearbyStop'],
            ),
      requestedOriginalPickup:
          jsonSerialization['requestedOriginalPickup'] as String,
      minutesDelta: jsonSerialization['minutesDelta'] as int?,
    );
  }

  _i7rnrfkh.MatchKind kind;

  _ic737w0u.RideWithStops ride;

  String pickupStop;

  String dropStop;

  int pickupMinutes;

  List<String> matchingDays;

  List<String> unmatchedDays;

  Map<String, int> availableSeatsByDay;

  List<String> explanations;

  List<String> adjustmentNotes;

  bool usesNearbyStop;

  String requestedOriginalPickup;

  int minutesDelta;

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchResult copyWith({
    _i7rnrfkh.MatchKind? kind,
    _ic737w0u.RideWithStops? ride,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
    List<String>? matchingDays,
    List<String>? unmatchedDays,
    Map<String, int>? availableSeatsByDay,
    List<String>? explanations,
    List<String>? adjustmentNotes,
    bool? usesNearbyStop,
    String? requestedOriginalPickup,
    int? minutesDelta,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchResult',
      'kind': kind.toJson(),
      'ride': ride.toJson(),
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'pickupMinutes': pickupMinutes,
      'matchingDays': matchingDays.toJson(),
      'unmatchedDays': unmatchedDays.toJson(),
      'availableSeatsByDay': availableSeatsByDay.toJson(),
      'explanations': explanations.toJson(),
      'adjustmentNotes': adjustmentNotes.toJson(),
      'usesNearbyStop': usesNearbyStop,
      'requestedOriginalPickup': requestedOriginalPickup,
      'minutesDelta': minutesDelta,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchResult',
      'kind': kind.toJson(),
      'ride': ride.toJsonForProtocol(),
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'pickupMinutes': pickupMinutes,
      'matchingDays': matchingDays.toJson(),
      'unmatchedDays': unmatchedDays.toJson(),
      'availableSeatsByDay': availableSeatsByDay.toJson(),
      'explanations': explanations.toJson(),
      'adjustmentNotes': adjustmentNotes.toJson(),
      'usesNearbyStop': usesNearbyStop,
      'requestedOriginalPickup': requestedOriginalPickup,
      'minutesDelta': minutesDelta,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchResultImpl extends MatchResult {
  _MatchResultImpl({
    required _i7rnrfkh.MatchKind kind,
    required _ic737w0u.RideWithStops ride,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required List<String> matchingDays,
    required List<String> unmatchedDays,
    required Map<String, int> availableSeatsByDay,
    required List<String> explanations,
    required List<String> adjustmentNotes,
    bool? usesNearbyStop,
    required String requestedOriginalPickup,
    int? minutesDelta,
  }) : super._(
         kind: kind,
         ride: ride,
         pickupStop: pickupStop,
         dropStop: dropStop,
         pickupMinutes: pickupMinutes,
         matchingDays: matchingDays,
         unmatchedDays: unmatchedDays,
         availableSeatsByDay: availableSeatsByDay,
         explanations: explanations,
         adjustmentNotes: adjustmentNotes,
         usesNearbyStop: usesNearbyStop,
         requestedOriginalPickup: requestedOriginalPickup,
         minutesDelta: minutesDelta,
       );

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchResult copyWith({
    _i7rnrfkh.MatchKind? kind,
    _ic737w0u.RideWithStops? ride,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
    List<String>? matchingDays,
    List<String>? unmatchedDays,
    Map<String, int>? availableSeatsByDay,
    List<String>? explanations,
    List<String>? adjustmentNotes,
    bool? usesNearbyStop,
    String? requestedOriginalPickup,
    int? minutesDelta,
  }) {
    return MatchResult(
      kind: kind ?? this.kind,
      ride: ride ?? this.ride.copyWith(),
      pickupStop: pickupStop ?? this.pickupStop,
      dropStop: dropStop ?? this.dropStop,
      pickupMinutes: pickupMinutes ?? this.pickupMinutes,
      matchingDays: matchingDays ?? this.matchingDays.map((e0) => e0).toList(),
      unmatchedDays:
          unmatchedDays ?? this.unmatchedDays.map((e0) => e0).toList(),
      availableSeatsByDay:
          availableSeatsByDay ??
          this.availableSeatsByDay.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      explanations: explanations ?? this.explanations.map((e0) => e0).toList(),
      adjustmentNotes:
          adjustmentNotes ?? this.adjustmentNotes.map((e0) => e0).toList(),
      usesNearbyStop: usesNearbyStop ?? this.usesNearbyStop,
      requestedOriginalPickup:
          requestedOriginalPickup ?? this.requestedOriginalPickup,
      minutesDelta: minutesDelta ?? this.minutesDelta,
    );
  }
}
