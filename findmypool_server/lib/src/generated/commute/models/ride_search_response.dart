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
import 'package:findmypool_server/src/generated/protocol.dart' as _imemcak0;
import 'package:serverpod/serverpod.dart' as _is;
import '../../commute/models/match_result.dart' as _imn0wyn9;

abstract class RideSearchResponse
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RideSearchResponse._({
    required this.exactMatches,
    required this.hasExactMatches,
    required this.alternativeCount,
    required this.message,
  });

  factory RideSearchResponse({
    required List<_imn0wyn9.MatchResult> exactMatches,
    required bool hasExactMatches,
    required int alternativeCount,
    required String message,
  }) = _RideSearchResponseImpl;

  factory RideSearchResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideSearchResponse(
      exactMatches: _imemcak0.Protocol()
          .deserialize<List<_imn0wyn9.MatchResult>>(
            jsonSerialization['exactMatches'],
          ),
      hasExactMatches: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasExactMatches'],
      ),
      alternativeCount: jsonSerialization['alternativeCount'] as int,
      message: jsonSerialization['message'] as String,
    );
  }

  List<_imn0wyn9.MatchResult> exactMatches;

  bool hasExactMatches;

  int alternativeCount;

  String message;

  /// Returns a shallow copy of this [RideSearchResponse]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideSearchResponse copyWith({
    List<_imn0wyn9.MatchResult>? exactMatches,
    bool? hasExactMatches,
    int? alternativeCount,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideSearchResponse',
      'exactMatches': exactMatches.toJson(valueToJson: (v) => v.toJson()),
      'hasExactMatches': hasExactMatches,
      'alternativeCount': alternativeCount,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideSearchResponse',
      'exactMatches': exactMatches.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'hasExactMatches': hasExactMatches,
      'alternativeCount': alternativeCount,
      'message': message,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RideSearchResponseImpl extends RideSearchResponse {
  _RideSearchResponseImpl({
    required List<_imn0wyn9.MatchResult> exactMatches,
    required bool hasExactMatches,
    required int alternativeCount,
    required String message,
  }) : super._(
         exactMatches: exactMatches,
         hasExactMatches: hasExactMatches,
         alternativeCount: alternativeCount,
         message: message,
       );

  /// Returns a shallow copy of this [RideSearchResponse]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideSearchResponse copyWith({
    List<_imn0wyn9.MatchResult>? exactMatches,
    bool? hasExactMatches,
    int? alternativeCount,
    String? message,
  }) {
    return RideSearchResponse(
      exactMatches:
          exactMatches ?? this.exactMatches.map((e0) => e0.copyWith()).toList(),
      hasExactMatches: hasExactMatches ?? this.hasExactMatches,
      alternativeCount: alternativeCount ?? this.alternativeCount,
      message: message ?? this.message,
    );
  }
}
