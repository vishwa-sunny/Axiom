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

abstract class Ride
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Ride._({
    this.id,
    required this.rideKey,
    required this.driverProfileId,
    required this.campusId,
    required this.driverName,
    required this.campusName,
    required this.rideType,
    required this.totalSeats,
    required this.recurringDays,
    this.notes,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) : isDemo = isDemo ?? true,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Ride({
    int? id,
    required String rideKey,
    required int driverProfileId,
    required int campusId,
    required String driverName,
    required String campusName,
    required _ingrm9q0.RideType rideType,
    required int totalSeats,
    required List<String> recurringDays,
    String? notes,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) = _RideImpl;

  factory Ride.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ride(
      id: jsonSerialization['id'] as int?,
      rideKey: jsonSerialization['rideKey'] as String,
      driverProfileId: jsonSerialization['driverProfileId'] as int,
      campusId: jsonSerialization['campusId'] as int,
      driverName: jsonSerialization['driverName'] as String,
      campusName: jsonSerialization['campusName'] as String,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      totalSeats: jsonSerialization['totalSeats'] as int,
      recurringDays: _i0xf3kg4.Protocol().deserialize<List<String>>(
        jsonSerialization['recurringDays'],
      ),
      notes: jsonSerialization['notes'] as String?,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String rideKey;

  int driverProfileId;

  int campusId;

  String driverName;

  String campusName;

  _ingrm9q0.RideType rideType;

  int totalSeats;

  List<String> recurringDays;

  String? notes;

  bool isDemo;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ride copyWith({
    int? id,
    String? rideKey,
    int? driverProfileId,
    int? campusId,
    String? driverName,
    String? campusName,
    _ingrm9q0.RideType? rideType,
    int? totalSeats,
    List<String>? recurringDays,
    String? notes,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'rideKey': rideKey,
      'driverProfileId': driverProfileId,
      'campusId': campusId,
      'driverName': driverName,
      'campusName': campusName,
      'rideType': rideType.toJson(),
      'totalSeats': totalSeats,
      'recurringDays': recurringDays.toJson(),
      if (notes != null) 'notes': notes,
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'rideKey': rideKey,
      'driverProfileId': driverProfileId,
      'campusId': campusId,
      'driverName': driverName,
      'campusName': campusName,
      'rideType': rideType.toJson(),
      'totalSeats': totalSeats,
      'recurringDays': recurringDays.toJson(),
      if (notes != null) 'notes': notes,
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideImpl extends Ride {
  _RideImpl({
    int? id,
    required String rideKey,
    required int driverProfileId,
    required int campusId,
    required String driverName,
    required String campusName,
    required _ingrm9q0.RideType rideType,
    required int totalSeats,
    required List<String> recurringDays,
    String? notes,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideKey: rideKey,
         driverProfileId: driverProfileId,
         campusId: campusId,
         driverName: driverName,
         campusName: campusName,
         rideType: rideType,
         totalSeats: totalSeats,
         recurringDays: recurringDays,
         notes: notes,
         isDemo: isDemo,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Ride copyWith({
    Object? id = _Undefined,
    String? rideKey,
    int? driverProfileId,
    int? campusId,
    String? driverName,
    String? campusName,
    _ingrm9q0.RideType? rideType,
    int? totalSeats,
    List<String>? recurringDays,
    Object? notes = _Undefined,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Ride(
      id: id is int? ? id : this.id,
      rideKey: rideKey ?? this.rideKey,
      driverProfileId: driverProfileId ?? this.driverProfileId,
      campusId: campusId ?? this.campusId,
      driverName: driverName ?? this.driverName,
      campusName: campusName ?? this.campusName,
      rideType: rideType ?? this.rideType,
      totalSeats: totalSeats ?? this.totalSeats,
      recurringDays:
          recurringDays ?? this.recurringDays.map((e0) => e0).toList(),
      notes: notes is String? ? notes : this.notes,
      isDemo: isDemo ?? this.isDemo,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
