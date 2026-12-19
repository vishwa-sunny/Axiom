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
import '../../commute/models/ride_request_status.dart' as _ixliyzs8;
import '../../commute/models/ride_type.dart' as _ingrm9q0;

abstract class RideRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRequest._({
    this.id,
    required this.requestKey,
    required this.rideId,
    required this.riderProfileId,
    required this.driverProfileId,
    required this.riderName,
    required this.driverName,
    required this.campusId,
    required this.pickupStop,
    required this.dropStop,
    required this.pickupMinutes,
    required this.travelDay,
    required this.tripDate,
    required this.rideType,
    required this.status,
    bool? isAlternative,
    this.alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    this.completedAt,
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isAlternative = isAlternative ?? false,
       driverMarkedComplete = driverMarkedComplete ?? false,
       riderMarkedComplete = riderMarkedComplete ?? false,
       pointsAwarded = pointsAwarded ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideRequest({
    int? id,
    required String requestKey,
    required int rideId,
    required int riderProfileId,
    required int driverProfileId,
    required String riderName,
    required String driverName,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required String travelDay,
    required String tripDate,
    required _ingrm9q0.RideType rideType,
    required _ixliyzs8.RideRequestStatus status,
    bool? isAlternative,
    String? alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt,
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideRequestImpl;

  factory RideRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequest(
      id: jsonSerialization['id'] as int?,
      requestKey: jsonSerialization['requestKey'] as String,
      rideId: jsonSerialization['rideId'] as int,
      riderProfileId: jsonSerialization['riderProfileId'] as int,
      driverProfileId: jsonSerialization['driverProfileId'] as int,
      riderName: jsonSerialization['riderName'] as String,
      driverName: jsonSerialization['driverName'] as String,
      campusId: jsonSerialization['campusId'] as int,
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int,
      travelDay: jsonSerialization['travelDay'] as String,
      tripDate: jsonSerialization['tripDate'] as String,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      status: _ixliyzs8.RideRequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      isAlternative: jsonSerialization['isAlternative'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isAlternative']),
      alternativeNote: jsonSerialization['alternativeNote'] as String?,
      driverMarkedComplete: jsonSerialization['driverMarkedComplete'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['driverMarkedComplete'],
            ),
      riderMarkedComplete: jsonSerialization['riderMarkedComplete'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['riderMarkedComplete'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      pointsAwarded: jsonSerialization['pointsAwarded'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['pointsAwarded']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String requestKey;

  int rideId;

  int riderProfileId;

  int driverProfileId;

  String riderName;

  String driverName;

  int campusId;

  String pickupStop;

  String dropStop;

  int pickupMinutes;

  String travelDay;

  String tripDate;

  _ingrm9q0.RideType rideType;

  _ixliyzs8.RideRequestStatus status;

  bool isAlternative;

  String? alternativeNote;

  bool driverMarkedComplete;

  bool riderMarkedComplete;

  DateTime? completedAt;

  bool pointsAwarded;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideRequest copyWith({
    int? id,
    String? requestKey,
    int? rideId,
    int? riderProfileId,
    int? driverProfileId,
    String? riderName,
    String? driverName,
    int? campusId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
    String? travelDay,
    String? tripDate,
    _ingrm9q0.RideType? rideType,
    _ixliyzs8.RideRequestStatus? status,
    bool? isAlternative,
    String? alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'rideId': rideId,
      'riderProfileId': riderProfileId,
      'driverProfileId': driverProfileId,
      'riderName': riderName,
      'driverName': driverName,
      'campusId': campusId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'pickupMinutes': pickupMinutes,
      'travelDay': travelDay,
      'tripDate': tripDate,
      'rideType': rideType.toJson(),
      'status': status.toJson(),
      'isAlternative': isAlternative,
      if (alternativeNote != null) 'alternativeNote': alternativeNote,
      'driverMarkedComplete': driverMarkedComplete,
      'riderMarkedComplete': riderMarkedComplete,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'rideId': rideId,
      'riderProfileId': riderProfileId,
      'driverProfileId': driverProfileId,
      'riderName': riderName,
      'driverName': driverName,
      'campusId': campusId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'pickupMinutes': pickupMinutes,
      'travelDay': travelDay,
      'tripDate': tripDate,
      'rideType': rideType.toJson(),
      'status': status.toJson(),
      'isAlternative': isAlternative,
      if (alternativeNote != null) 'alternativeNote': alternativeNote,
      'driverMarkedComplete': driverMarkedComplete,
      'riderMarkedComplete': riderMarkedComplete,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestImpl extends RideRequest {
  _RideRequestImpl({
    int? id,
    required String requestKey,
    required int rideId,
    required int riderProfileId,
    required int driverProfileId,
    required String riderName,
    required String driverName,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required String travelDay,
    required String tripDate,
    required _ingrm9q0.RideType rideType,
    required _ixliyzs8.RideRequestStatus status,
    bool? isAlternative,
    String? alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt,
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         requestKey: requestKey,
         rideId: rideId,
         riderProfileId: riderProfileId,
         driverProfileId: driverProfileId,
         riderName: riderName,
         driverName: driverName,
         campusId: campusId,
         pickupStop: pickupStop,
         dropStop: dropStop,
         pickupMinutes: pickupMinutes,
         travelDay: travelDay,
         tripDate: tripDate,
         rideType: rideType,
         status: status,
         isAlternative: isAlternative,
         alternativeNote: alternativeNote,
         driverMarkedComplete: driverMarkedComplete,
         riderMarkedComplete: riderMarkedComplete,
         completedAt: completedAt,
         pointsAwarded: pointsAwarded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRequest copyWith({
    Object? id = _Undefined,
    String? requestKey,
    int? rideId,
    int? riderProfileId,
    int? driverProfileId,
    String? riderName,
    String? driverName,
    int? campusId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
    String? travelDay,
    String? tripDate,
    _ingrm9q0.RideType? rideType,
    _ixliyzs8.RideRequestStatus? status,
    bool? isAlternative,
    Object? alternativeNote = _Undefined,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideRequest(
      id: id is int? ? id : this.id,
      requestKey: requestKey ?? this.requestKey,
      rideId: rideId ?? this.rideId,
      riderProfileId: riderProfileId ?? this.riderProfileId,
      driverProfileId: driverProfileId ?? this.driverProfileId,
      riderName: riderName ?? this.riderName,
      driverName: driverName ?? this.driverName,
      campusId: campusId ?? this.campusId,
      pickupStop: pickupStop ?? this.pickupStop,
      dropStop: dropStop ?? this.dropStop,
      pickupMinutes: pickupMinutes ?? this.pickupMinutes,
      travelDay: travelDay ?? this.travelDay,
      tripDate: tripDate ?? this.tripDate,
      rideType: rideType ?? this.rideType,
      status: status ?? this.status,
      isAlternative: isAlternative ?? this.isAlternative,
      alternativeNote: alternativeNote is String?
          ? alternativeNote
          : this.alternativeNote,
      driverMarkedComplete: driverMarkedComplete ?? this.driverMarkedComplete,
      riderMarkedComplete: riderMarkedComplete ?? this.riderMarkedComplete,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
