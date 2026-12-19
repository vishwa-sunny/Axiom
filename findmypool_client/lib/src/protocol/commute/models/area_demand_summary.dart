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

abstract class AreaDemandSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AreaDemandSummary._({
    required this.campusId,
    required this.pickupArea,
    required this.travelDay,
    required this.requestCount,
    required this.summaryText,
  });

  factory AreaDemandSummary({
    required int campusId,
    required String pickupArea,
    required String travelDay,
    required int requestCount,
    required String summaryText,
  }) = _AreaDemandSummaryImpl;

  factory AreaDemandSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return AreaDemandSummary(
      campusId: jsonSerialization['campusId'] as int,
      pickupArea: jsonSerialization['pickupArea'] as String,
      travelDay: jsonSerialization['travelDay'] as String,
      requestCount: jsonSerialization['requestCount'] as int,
      summaryText: jsonSerialization['summaryText'] as String,
    );
  }

  int campusId;

  String pickupArea;

  String travelDay;

  int requestCount;

  String summaryText;

  /// Returns a shallow copy of this [AreaDemandSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AreaDemandSummary copyWith({
    int? campusId,
    String? pickupArea,
    String? travelDay,
    int? requestCount,
    String? summaryText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AreaDemandSummary',
      'campusId': campusId,
      'pickupArea': pickupArea,
      'travelDay': travelDay,
      'requestCount': requestCount,
      'summaryText': summaryText,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AreaDemandSummary',
      'campusId': campusId,
      'pickupArea': pickupArea,
      'travelDay': travelDay,
      'requestCount': requestCount,
      'summaryText': summaryText,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AreaDemandSummaryImpl extends AreaDemandSummary {
  _AreaDemandSummaryImpl({
    required int campusId,
    required String pickupArea,
    required String travelDay,
    required int requestCount,
    required String summaryText,
  }) : super._(
         campusId: campusId,
         pickupArea: pickupArea,
         travelDay: travelDay,
         requestCount: requestCount,
         summaryText: summaryText,
       );

  /// Returns a shallow copy of this [AreaDemandSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AreaDemandSummary copyWith({
    int? campusId,
    String? pickupArea,
    String? travelDay,
    int? requestCount,
    String? summaryText,
  }) {
    return AreaDemandSummary(
      campusId: campusId ?? this.campusId,
      pickupArea: pickupArea ?? this.pickupArea,
      travelDay: travelDay ?? this.travelDay,
      requestCount: requestCount ?? this.requestCount,
      summaryText: summaryText ?? this.summaryText,
    );
  }
}
