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

abstract class RideStopInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideStopInput._({
    required this.stopName,
    required this.pickupMinutes,
  });

  factory RideStopInput({
    required String stopName,
    required int pickupMinutes,
  }) = _RideStopInputImpl;

  factory RideStopInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStopInput(
      stopName: jsonSerialization['stopName'] as String,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int,
    );
  }

  String stopName;

  int pickupMinutes;

  /// Returns a shallow copy of this [RideStopInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideStopInput copyWith({
    String? stopName,
    int? pickupMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStopInput',
      'stopName': stopName,
      'pickupMinutes': pickupMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStopInput',
      'stopName': stopName,
      'pickupMinutes': pickupMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideStopInputImpl extends RideStopInput {
  _RideStopInputImpl({
    required String stopName,
    required int pickupMinutes,
  }) : super._(
         stopName: stopName,
         pickupMinutes: pickupMinutes,
       );

  /// Returns a shallow copy of this [RideStopInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideStopInput copyWith({
    String? stopName,
    int? pickupMinutes,
  }) {
    return RideStopInput(
      stopName: stopName ?? this.stopName,
      pickupMinutes: pickupMinutes ?? this.pickupMinutes,
    );
  }
}
