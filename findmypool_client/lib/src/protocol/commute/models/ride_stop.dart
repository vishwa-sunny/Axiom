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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RideStop
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideStop._({
    this.id,
    required this.rideId,
    required this.stopName,
    required this.stopOrder,
    required this.pickupMinutes,
  });

  factory RideStop({
    int? id,
    required int rideId,
    required String stopName,
    required int stopOrder,
    required int pickupMinutes,
  }) = _RideStopImpl;

  factory RideStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStop(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      stopName: jsonSerialization['stopName'] as String,
      stopOrder: jsonSerialization['stopOrder'] as int,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  String stopName;

  int stopOrder;

  int pickupMinutes;

  /// Returns a shallow copy of this [RideStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideStop copyWith({
    int? id,
    int? rideId,
    String? stopName,
    int? stopOrder,
    int? pickupMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStop',
      if (id != null) 'id': id,
      'rideId': rideId,
      'stopName': stopName,
      'stopOrder': stopOrder,
      'pickupMinutes': pickupMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStop',
      if (id != null) 'id': id,
      'rideId': rideId,
      'stopName': stopName,
      'stopOrder': stopOrder,
      'pickupMinutes': pickupMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideStopImpl extends RideStop {
  _RideStopImpl({
    int? id,
    required int rideId,
    required String stopName,
    required int stopOrder,
    required int pickupMinutes,
  }) : super._(
         id: id,
         rideId: rideId,
         stopName: stopName,
         stopOrder: stopOrder,
         pickupMinutes: pickupMinutes,
       );

  /// Returns a shallow copy of this [RideStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideStop copyWith({
    Object? id = _Undefined,
    int? rideId,
    String? stopName,
    int? stopOrder,
    int? pickupMinutes,
  }) {
    return RideStop(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      stopName: stopName ?? this.stopName,
      stopOrder: stopOrder ?? this.stopOrder,
      pickupMinutes: pickupMinutes ?? this.pickupMinutes,
    );
  }
}
