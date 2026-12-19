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

abstract class SavedUnmatchedRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavedUnmatchedRequest._({
    this.id,
    required this.requestKey,
    required this.riderProfileId,
    required this.riderName,
    required this.campusId,
    required this.campusName,
    required this.pickupArea,
    required this.dropStop,
    required this.preferredStartMinutes,
    required this.preferredEndMinutes,
    required this.rideType,
    required this.travelDays,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SavedUnmatchedRequest({
    int? id,
    required String requestKey,
    required int riderProfileId,
    required String riderName,
    required int campusId,
    required String campusName,
    required String pickupArea,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ingrm9q0.RideType rideType,
    required List<String> travelDays,
    DateTime? createdAt,
  }) = _SavedUnmatchedRequestImpl;

  factory SavedUnmatchedRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SavedUnmatchedRequest(
      id: jsonSerialization['id'] as int?,
      requestKey: jsonSerialization['requestKey'] as String,
      riderProfileId: jsonSerialization['riderProfileId'] as int,
      riderName: jsonSerialization['riderName'] as String,
      campusId: jsonSerialization['campusId'] as int,
      campusName: jsonSerialization['campusName'] as String,
      pickupArea: jsonSerialization['pickupArea'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      preferredStartMinutes: jsonSerialization['preferredStartMinutes'] as int,
      preferredEndMinutes: jsonSerialization['preferredEndMinutes'] as int,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      travelDays: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['travelDays'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String requestKey;

  int riderProfileId;

  String riderName;

  int campusId;

  String campusName;

  String pickupArea;

  String dropStop;

  int preferredStartMinutes;

  int preferredEndMinutes;

  _ingrm9q0.RideType rideType;

  List<String> travelDays;

  DateTime createdAt;

  /// Returns a shallow copy of this [SavedUnmatchedRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavedUnmatchedRequest copyWith({
    int? id,
    String? requestKey,
    int? riderProfileId,
    String? riderName,
    int? campusId,
    String? campusName,
    String? pickupArea,
    String? dropStop,
    int? preferredStartMinutes,
    int? preferredEndMinutes,
    _ingrm9q0.RideType? rideType,
    List<String>? travelDays,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedUnmatchedRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'riderProfileId': riderProfileId,
      'riderName': riderName,
      'campusId': campusId,
      'campusName': campusName,
      'pickupArea': pickupArea,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType.toJson(),
      'travelDays': travelDays.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedUnmatchedRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'riderProfileId': riderProfileId,
      'riderName': riderName,
      'campusId': campusId,
      'campusName': campusName,
      'pickupArea': pickupArea,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType.toJson(),
      'travelDays': travelDays.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedUnmatchedRequestImpl extends SavedUnmatchedRequest {
  _SavedUnmatchedRequestImpl({
    int? id,
    required String requestKey,
    required int riderProfileId,
    required String riderName,
    required int campusId,
    required String campusName,
    required String pickupArea,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ingrm9q0.RideType rideType,
    required List<String> travelDays,
    DateTime? createdAt,
  }) : super._(
         id: id,
         requestKey: requestKey,
         riderProfileId: riderProfileId,
         riderName: riderName,
         campusId: campusId,
         campusName: campusName,
         pickupArea: pickupArea,
         dropStop: dropStop,
         preferredStartMinutes: preferredStartMinutes,
         preferredEndMinutes: preferredEndMinutes,
         rideType: rideType,
         travelDays: travelDays,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedUnmatchedRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavedUnmatchedRequest copyWith({
    Object? id = _Undefined,
    String? requestKey,
    int? riderProfileId,
    String? riderName,
    int? campusId,
    String? campusName,
    String? pickupArea,
    String? dropStop,
    int? preferredStartMinutes,
    int? preferredEndMinutes,
    _ingrm9q0.RideType? rideType,
    List<String>? travelDays,
    DateTime? createdAt,
  }) {
    return SavedUnmatchedRequest(
      id: id is int? ? id : this.id,
      requestKey: requestKey ?? this.requestKey,
      riderProfileId: riderProfileId ?? this.riderProfileId,
      riderName: riderName ?? this.riderName,
      campusId: campusId ?? this.campusId,
      campusName: campusName ?? this.campusName,
      pickupArea: pickupArea ?? this.pickupArea,
      dropStop: dropStop ?? this.dropStop,
      preferredStartMinutes:
          preferredStartMinutes ?? this.preferredStartMinutes,
      preferredEndMinutes: preferredEndMinutes ?? this.preferredEndMinutes,
      rideType: rideType ?? this.rideType,
      travelDays: travelDays ?? this.travelDays.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
