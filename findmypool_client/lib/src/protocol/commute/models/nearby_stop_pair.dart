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

abstract class NearbyStopPair
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NearbyStopPair._({
    this.id,
    required this.campusId,
    required this.stopName,
    required this.nearbyStopName,
    required this.note,
    bool? isDemo,
  }) : isDemo = isDemo ?? true;

  factory NearbyStopPair({
    int? id,
    required int campusId,
    required String stopName,
    required String nearbyStopName,
    required String note,
    bool? isDemo,
  }) = _NearbyStopPairImpl;

  factory NearbyStopPair.fromJson(Map<String, dynamic> jsonSerialization) {
    return NearbyStopPair(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      stopName: jsonSerialization['stopName'] as String,
      nearbyStopName: jsonSerialization['nearbyStopName'] as String,
      note: jsonSerialization['note'] as String,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int campusId;

  String stopName;

  String nearbyStopName;

  String note;

  bool isDemo;

  /// Returns a shallow copy of this [NearbyStopPair]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NearbyStopPair copyWith({
    int? id,
    int? campusId,
    String? stopName,
    String? nearbyStopName,
    String? note,
    bool? isDemo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearbyStopPair',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'nearbyStopName': nearbyStopName,
      'note': note,
      'isDemo': isDemo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearbyStopPair',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'nearbyStopName': nearbyStopName,
      'note': note,
      'isDemo': isDemo,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NearbyStopPairImpl extends NearbyStopPair {
  _NearbyStopPairImpl({
    int? id,
    required int campusId,
    required String stopName,
    required String nearbyStopName,
    required String note,
    bool? isDemo,
  }) : super._(
         id: id,
         campusId: campusId,
         stopName: stopName,
         nearbyStopName: nearbyStopName,
         note: note,
         isDemo: isDemo,
       );

  /// Returns a shallow copy of this [NearbyStopPair]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NearbyStopPair copyWith({
    Object? id = _Undefined,
    int? campusId,
    String? stopName,
    String? nearbyStopName,
    String? note,
    bool? isDemo,
  }) {
    return NearbyStopPair(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      stopName: stopName ?? this.stopName,
      nearbyStopName: nearbyStopName ?? this.nearbyStopName,
      note: note ?? this.note,
      isDemo: isDemo ?? this.isDemo,
    );
  }
}
