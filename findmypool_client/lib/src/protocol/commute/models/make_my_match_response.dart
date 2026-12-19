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
import '../../commute/models/match_result.dart' as _imn0wyn9;

abstract class MakeMyMatchResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MakeMyMatchResponse._({
    required this.alternatives,
    required this.hasAlternatives,
    required this.message,
  });

  factory MakeMyMatchResponse({
    required List<_imn0wyn9.MatchResult> alternatives,
    required bool hasAlternatives,
    required String message,
  }) = _MakeMyMatchResponseImpl;

  factory MakeMyMatchResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return MakeMyMatchResponse(
      alternatives: _i0xf3kg4.Protocol()
          .deserialize<List<_imn0wyn9.MatchResult>>(
            jsonSerialization['alternatives'],
          ),
      hasAlternatives: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasAlternatives'],
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  List<_imn0wyn9.MatchResult> alternatives;

  bool hasAlternatives;

  String message;

  /// Returns a shallow copy of this [MakeMyMatchResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MakeMyMatchResponse copyWith({
    List<_imn0wyn9.MatchResult>? alternatives,
    bool? hasAlternatives,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MakeMyMatchResponse',
      'alternatives': alternatives.toJson(valueToJson: (v) => v.toJson()),
      'hasAlternatives': hasAlternatives,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MakeMyMatchResponse',
      'alternatives': alternatives.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'hasAlternatives': hasAlternatives,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MakeMyMatchResponseImpl extends MakeMyMatchResponse {
  _MakeMyMatchResponseImpl({
    required List<_imn0wyn9.MatchResult> alternatives,
    required bool hasAlternatives,
    required String message,
  }) : super._(
         alternatives: alternatives,
         hasAlternatives: hasAlternatives,
         message: message,
       );

  /// Returns a shallow copy of this [MakeMyMatchResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MakeMyMatchResponse copyWith({
    List<_imn0wyn9.MatchResult>? alternatives,
    bool? hasAlternatives,
    String? message,
  }) {
    return MakeMyMatchResponse(
      alternatives:
          alternatives ?? this.alternatives.map((e0) => e0.copyWith()).toList(),
      hasAlternatives: hasAlternatives ?? this.hasAlternatives,
      message: message ?? this.message,
    );
  }
}
