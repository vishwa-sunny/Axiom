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

abstract class CampusStop
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusStop._({
    this.id,
    required this.campusId,
    required this.stopName,
    required this.areaGroup,
    required this.sortOrder,
    bool? isDemo,
  }) : isDemo = isDemo ?? true;

  factory CampusStop({
    int? id,
    required int campusId,
    required String stopName,
    required String areaGroup,
    required int sortOrder,
    bool? isDemo,
  }) = _CampusStopImpl;

  factory CampusStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusStop(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      stopName: jsonSerialization['stopName'] as String,
      areaGroup: jsonSerialization['areaGroup'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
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

  String areaGroup;

  int sortOrder;

  bool isDemo;

  /// Returns a shallow copy of this [CampusStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusStop copyWith({
    int? id,
    int? campusId,
    String? stopName,
    String? areaGroup,
    int? sortOrder,
    bool? isDemo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusStop',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'areaGroup': areaGroup,
      'sortOrder': sortOrder,
      'isDemo': isDemo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusStop',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'areaGroup': areaGroup,
      'sortOrder': sortOrder,
      'isDemo': isDemo,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusStopImpl extends CampusStop {
  _CampusStopImpl({
    int? id,
    required int campusId,
    required String stopName,
    required String areaGroup,
    required int sortOrder,
    bool? isDemo,
  }) : super._(
         id: id,
         campusId: campusId,
         stopName: stopName,
         areaGroup: areaGroup,
         sortOrder: sortOrder,
         isDemo: isDemo,
       );

  /// Returns a shallow copy of this [CampusStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusStop copyWith({
    Object? id = _Undefined,
    int? campusId,
    String? stopName,
    String? areaGroup,
    int? sortOrder,
    bool? isDemo,
  }) {
    return CampusStop(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      stopName: stopName ?? this.stopName,
      areaGroup: areaGroup ?? this.areaGroup,
      sortOrder: sortOrder ?? this.sortOrder,
      isDemo: isDemo ?? this.isDemo,
    );
  }
}
