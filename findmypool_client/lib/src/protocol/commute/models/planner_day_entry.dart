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
import '../../commute/models/planner_day_status.dart' as _i0m7r9aq;

abstract class PlannerDayEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlannerDayEntry._({
    required this.day,
    required this.status,
    required this.statusLabel,
    required this.summary,
    required this.matchingRideCount,
    required this.pendingCount,
    required this.confirmedCount,
    this.activeRequestId,
    this.pickupStop,
    this.dropStop,
    this.pickupMinutes,
  });

  factory PlannerDayEntry({
    required String day,
    required _i0m7r9aq.PlannerDayStatus status,
    required String statusLabel,
    required String summary,
    required int matchingRideCount,
    required int pendingCount,
    required int confirmedCount,
    int? activeRequestId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
  }) = _PlannerDayEntryImpl;

  factory PlannerDayEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlannerDayEntry(
      day: jsonSerialization['day'] as String,
      status: _i0m7r9aq.PlannerDayStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      statusLabel: jsonSerialization['statusLabel'] as String,
      summary: jsonSerialization['summary'] as String,
      matchingRideCount: jsonSerialization['matchingRideCount'] as int,
      pendingCount: jsonSerialization['pendingCount'] as int,
      confirmedCount: jsonSerialization['confirmedCount'] as int,
      activeRequestId: jsonSerialization['activeRequestId'] as int?,
      pickupStop: jsonSerialization['pickupStop'] as String?,
      dropStop: jsonSerialization['dropStop'] as String?,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int?,
    );
  }

  String day;

  _i0m7r9aq.PlannerDayStatus status;

  String statusLabel;

  String summary;

  int matchingRideCount;

  int pendingCount;

  int confirmedCount;

  int? activeRequestId;

  String? pickupStop;

  String? dropStop;

  int? pickupMinutes;

  /// Returns a shallow copy of this [PlannerDayEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlannerDayEntry copyWith({
    String? day,
    _i0m7r9aq.PlannerDayStatus? status,
    String? statusLabel,
    String? summary,
    int? matchingRideCount,
    int? pendingCount,
    int? confirmedCount,
    int? activeRequestId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlannerDayEntry',
      'day': day,
      'status': status.toJson(),
      'statusLabel': statusLabel,
      'summary': summary,
      'matchingRideCount': matchingRideCount,
      'pendingCount': pendingCount,
      'confirmedCount': confirmedCount,
      if (activeRequestId != null) 'activeRequestId': activeRequestId,
      if (pickupStop != null) 'pickupStop': pickupStop,
      if (dropStop != null) 'dropStop': dropStop,
      if (pickupMinutes != null) 'pickupMinutes': pickupMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlannerDayEntry',
      'day': day,
      'status': status.toJson(),
      'statusLabel': statusLabel,
      'summary': summary,
      'matchingRideCount': matchingRideCount,
      'pendingCount': pendingCount,
      'confirmedCount': confirmedCount,
      if (activeRequestId != null) 'activeRequestId': activeRequestId,
      if (pickupStop != null) 'pickupStop': pickupStop,
      if (dropStop != null) 'dropStop': dropStop,
      if (pickupMinutes != null) 'pickupMinutes': pickupMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlannerDayEntryImpl extends PlannerDayEntry {
  _PlannerDayEntryImpl({
    required String day,
    required _i0m7r9aq.PlannerDayStatus status,
    required String statusLabel,
    required String summary,
    required int matchingRideCount,
    required int pendingCount,
    required int confirmedCount,
    int? activeRequestId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
  }) : super._(
         day: day,
         status: status,
         statusLabel: statusLabel,
         summary: summary,
         matchingRideCount: matchingRideCount,
         pendingCount: pendingCount,
         confirmedCount: confirmedCount,
         activeRequestId: activeRequestId,
         pickupStop: pickupStop,
         dropStop: dropStop,
         pickupMinutes: pickupMinutes,
       );

  /// Returns a shallow copy of this [PlannerDayEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlannerDayEntry copyWith({
    String? day,
    _i0m7r9aq.PlannerDayStatus? status,
    String? statusLabel,
    String? summary,
    int? matchingRideCount,
    int? pendingCount,
    int? confirmedCount,
    Object? activeRequestId = _Undefined,
    Object? pickupStop = _Undefined,
    Object? dropStop = _Undefined,
    Object? pickupMinutes = _Undefined,
  }) {
    return PlannerDayEntry(
      day: day ?? this.day,
      status: status ?? this.status,
      statusLabel: statusLabel ?? this.statusLabel,
      summary: summary ?? this.summary,
      matchingRideCount: matchingRideCount ?? this.matchingRideCount,
      pendingCount: pendingCount ?? this.pendingCount,
      confirmedCount: confirmedCount ?? this.confirmedCount,
      activeRequestId: activeRequestId is int?
          ? activeRequestId
          : this.activeRequestId,
      pickupStop: pickupStop is String? ? pickupStop : this.pickupStop,
      dropStop: dropStop is String? ? dropStop : this.dropStop,
      pickupMinutes: pickupMinutes is int? ? pickupMinutes : this.pickupMinutes,
    );
  }
}
