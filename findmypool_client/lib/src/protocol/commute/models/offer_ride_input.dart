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
import '../../commute/models/ride_stop_input.dart' as _ig6spdi6;
import '../../commute/models/ride_type.dart' as _ingrm9q0;

abstract class OfferRideInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OfferRideInput._({
    required this.driverProfileId,
    required this.campusId,
    required this.rideType,
    required this.stops,
    required this.totalSeats,
    required this.recurringDays,
    this.notes,
  });

  factory OfferRideInput({
    required int driverProfileId,
    required int campusId,
    required _ingrm9q0.RideType rideType,
    required List<_ig6spdi6.RideStopInput> stops,
    required int totalSeats,
    required List<String> recurringDays,
    String? notes,
  }) = _OfferRideInputImpl;

  factory OfferRideInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfferRideInput(
      driverProfileId: jsonSerialization['driverProfileId'] as int,
      campusId: jsonSerialization['campusId'] as int,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      stops: _i0xf3kg4.Protocol().deserialize<List<_ig6spdi6.RideStopInput>>(
        jsonSerialization['stops'],
      ),
      totalSeats: jsonSerialization['totalSeats'] as int,
      recurringDays: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['recurringDays'],
      ),
      notes: jsonSerialization['notes'] as String?,
    );
  }

  int driverProfileId;

  int campusId;

  _ingrm9q0.RideType rideType;

  List<_ig6spdi6.RideStopInput> stops;

  int totalSeats;

  List<String> recurringDays;

  String? notes;

  /// Returns a shallow copy of this [OfferRideInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OfferRideInput copyWith({
    int? driverProfileId,
    int? campusId,
    _ingrm9q0.RideType? rideType,
    List<_ig6spdi6.RideStopInput>? stops,
    int? totalSeats,
    List<String>? recurringDays,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfferRideInput',
      'driverProfileId': driverProfileId,
      'campusId': campusId,
      'rideType': rideType.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      'totalSeats': totalSeats,
      'recurringDays': recurringDays.toJson(),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfferRideInput',
      'driverProfileId': driverProfileId,
      'campusId': campusId,
      'rideType': rideType.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalSeats': totalSeats,
      'recurringDays': recurringDays.toJson(),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferRideInputImpl extends OfferRideInput {
  _OfferRideInputImpl({
    required int driverProfileId,
    required int campusId,
    required _ingrm9q0.RideType rideType,
    required List<_ig6spdi6.RideStopInput> stops,
    required int totalSeats,
    required List<String> recurringDays,
    String? notes,
  }) : super._(
         driverProfileId: driverProfileId,
         campusId: campusId,
         rideType: rideType,
         stops: stops,
         totalSeats: totalSeats,
         recurringDays: recurringDays,
         notes: notes,
       );

  /// Returns a shallow copy of this [OfferRideInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OfferRideInput copyWith({
    int? driverProfileId,
    int? campusId,
    _ingrm9q0.RideType? rideType,
    List<_ig6spdi6.RideStopInput>? stops,
    int? totalSeats,
    List<String>? recurringDays,
    Object? notes = _Undefined,
  }) {
    return OfferRideInput(
      driverProfileId: driverProfileId ?? this.driverProfileId,
      campusId: campusId ?? this.campusId,
      rideType: rideType ?? this.rideType,
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      totalSeats: totalSeats ?? this.totalSeats,
      recurringDays:
          recurringDays ?? this.recurringDays.map((e0) => e0).toList(),
      notes: notes is String? ? notes : this.notes,
    );
  }
}
