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
import '../../commute/models/ride_type.dart' as _ingrm9q0;

abstract class RideSearchQuery
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideSearchQuery._({
    required this.campusId,
    bool? filterByCampus,
    required this.pickupStop,
    required this.dropStop,
    required this.preferredStartMinutes,
    required this.preferredEndMinutes,
    required this.rideType,
    required this.travelDays,
    int? alternativeWindowMinutes,
  }) : filterByCampus = filterByCampus ?? true,
       alternativeWindowMinutes = alternativeWindowMinutes ?? 15;

  factory RideSearchQuery({
    required int campusId,
    bool? filterByCampus,
    required String pickupStop,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ingrm9q0.RideType rideType,
    required List<String> travelDays,
    int? alternativeWindowMinutes,
  }) = _RideSearchQueryImpl;

  factory RideSearchQuery.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideSearchQuery(
      campusId: jsonSerialization['campusId'] as int,
      filterByCampus: jsonSerialization['filterByCampus'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['filterByCampus'],
            ),
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      preferredStartMinutes: jsonSerialization['preferredStartMinutes'] as int,
      preferredEndMinutes: jsonSerialization['preferredEndMinutes'] as int,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      travelDays: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['travelDays'],
      ),
      alternativeWindowMinutes:
          jsonSerialization['alternativeWindowMinutes'] as int?,
    );
  }

  int campusId;

  bool filterByCampus;

  String pickupStop;

  String dropStop;

  int preferredStartMinutes;

  int preferredEndMinutes;

  _ingrm9q0.RideType rideType;

  List<String> travelDays;

  int alternativeWindowMinutes;

  /// Returns a shallow copy of this [RideSearchQuery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideSearchQuery copyWith({
    int? campusId,
    bool? filterByCampus,
    String? pickupStop,
    String? dropStop,
    int? preferredStartMinutes,
    int? preferredEndMinutes,
    _ingrm9q0.RideType? rideType,
    List<String>? travelDays,
    int? alternativeWindowMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideSearchQuery',
      'campusId': campusId,
      'filterByCampus': filterByCampus,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType.toJson(),
      'travelDays': travelDays.toJson(),
      'alternativeWindowMinutes': alternativeWindowMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideSearchQuery',
      'campusId': campusId,
      'filterByCampus': filterByCampus,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType.toJson(),
      'travelDays': travelDays.toJson(),
      'alternativeWindowMinutes': alternativeWindowMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideSearchQueryImpl extends RideSearchQuery {
  _RideSearchQueryImpl({
    required int campusId,
    bool? filterByCampus,
    required String pickupStop,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ingrm9q0.RideType rideType,
    required List<String> travelDays,
    int? alternativeWindowMinutes,
  }) : super._(
         campusId: campusId,
         filterByCampus: filterByCampus,
         pickupStop: pickupStop,
         dropStop: dropStop,
         preferredStartMinutes: preferredStartMinutes,
         preferredEndMinutes: preferredEndMinutes,
         rideType: rideType,
         travelDays: travelDays,
         alternativeWindowMinutes: alternativeWindowMinutes,
       );

  /// Returns a shallow copy of this [RideSearchQuery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideSearchQuery copyWith({
    int? campusId,
    bool? filterByCampus,
    String? pickupStop,
    String? dropStop,
    int? preferredStartMinutes,
    int? preferredEndMinutes,
    _ingrm9q0.RideType? rideType,
    List<String>? travelDays,
    int? alternativeWindowMinutes,
  }) {
    return RideSearchQuery(
      campusId: campusId ?? this.campusId,
      filterByCampus: filterByCampus ?? this.filterByCampus,
      pickupStop: pickupStop ?? this.pickupStop,
      dropStop: dropStop ?? this.dropStop,
      preferredStartMinutes:
          preferredStartMinutes ?? this.preferredStartMinutes,
      preferredEndMinutes: preferredEndMinutes ?? this.preferredEndMinutes,
      rideType: rideType ?? this.rideType,
      travelDays: travelDays ?? this.travelDays.map((e0) => e0).toList(),
      alternativeWindowMinutes:
          alternativeWindowMinutes ?? this.alternativeWindowMinutes,
    );
  }
}
