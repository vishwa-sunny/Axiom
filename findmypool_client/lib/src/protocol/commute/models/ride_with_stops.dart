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
import '../../commute/models/ride.dart' as _irqwrg4p;
import '../../commute/models/ride_stop.dart' as _i3dpye2y;

abstract class RideWithStops
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideWithStops._({
    required this.ride,
    required this.stops,
    required this.availableSeatsByDay,
    required this.confirmedCountByDay,
  });

  factory RideWithStops({
    required _irqwrg4p.Ride ride,
    required List<_i3dpye2y.RideStop> stops,
    required Map<String, int> availableSeatsByDay,
    required Map<String, int> confirmedCountByDay,
  }) = _RideWithStopsImpl;

  factory RideWithStops.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideWithStops(
      ride: _i0xf3kg4.Protocol().deserialize<_irqwrg4p.Ride>(
        jsonSerialization['ride'],
      ),
      stops: _i0xf3kg4.Protocol().deserialize<List<_i3dpye2y.RideStop>>(
        jsonSerialization['stops'],
      ),
      availableSeatsByDay: _i0xf3kg4.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['availableSeatsByDay'],
      ),
      confirmedCountByDay: _i0xf3kg4.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['confirmedCountByDay'],
      ),
    );
  }

  _irqwrg4p.Ride ride;

  List<_i3dpye2y.RideStop> stops;

  Map<String, int> availableSeatsByDay;

  Map<String, int> confirmedCountByDay;

  /// Returns a shallow copy of this [RideWithStops]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideWithStops copyWith({
    _irqwrg4p.Ride? ride,
    List<_i3dpye2y.RideStop>? stops,
    Map<String, int>? availableSeatsByDay,
    Map<String, int>? confirmedCountByDay,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideWithStops',
      'ride': ride.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      'availableSeatsByDay': availableSeatsByDay.toJson(),
      'confirmedCountByDay': confirmedCountByDay.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideWithStops',
      'ride': ride.toJsonForProtocol(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'availableSeatsByDay': availableSeatsByDay.toJson(),
      'confirmedCountByDay': confirmedCountByDay.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideWithStopsImpl extends RideWithStops {
  _RideWithStopsImpl({
    required _irqwrg4p.Ride ride,
    required List<_i3dpye2y.RideStop> stops,
    required Map<String, int> availableSeatsByDay,
    required Map<String, int> confirmedCountByDay,
  }) : super._(
         ride: ride,
         stops: stops,
         availableSeatsByDay: availableSeatsByDay,
         confirmedCountByDay: confirmedCountByDay,
       );

  /// Returns a shallow copy of this [RideWithStops]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideWithStops copyWith({
    _irqwrg4p.Ride? ride,
    List<_i3dpye2y.RideStop>? stops,
    Map<String, int>? availableSeatsByDay,
    Map<String, int>? confirmedCountByDay,
  }) {
    return RideWithStops(
      ride: ride ?? this.ride.copyWith(),
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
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
      confirmedCountByDay:
          confirmedCountByDay ??
          this.confirmedCountByDay.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
