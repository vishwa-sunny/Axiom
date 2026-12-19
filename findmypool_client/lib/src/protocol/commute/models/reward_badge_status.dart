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

abstract class RewardBadgeStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardBadgeStatus._({
    required this.badgeId,
    required this.title,
    required this.description,
    required this.unlocked,
    required this.currentProgress,
    required this.targetProgress,
  });

  factory RewardBadgeStatus({
    required String badgeId,
    required String title,
    required String description,
    required bool unlocked,
    required int currentProgress,
    required int targetProgress,
  }) = _RewardBadgeStatusImpl;

  factory RewardBadgeStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardBadgeStatus(
      badgeId: jsonSerialization['badgeId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      unlocked: _isc.BoolJsonExtension.fromJson(jsonSerialization['unlocked']),
      currentProgress: jsonSerialization['currentProgress'] as int,
      targetProgress: jsonSerialization['targetProgress'] as int,
    );
  }

  String badgeId;

  String title;

  String description;

  bool unlocked;

  int currentProgress;

  int targetProgress;

  /// Returns a shallow copy of this [RewardBadgeStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardBadgeStatus copyWith({
    String? badgeId,
    String? title,
    String? description,
    bool? unlocked,
    int? currentProgress,
    int? targetProgress,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardBadgeStatus',
      'badgeId': badgeId,
      'title': title,
      'description': description,
      'unlocked': unlocked,
      'currentProgress': currentProgress,
      'targetProgress': targetProgress,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardBadgeStatus',
      'badgeId': badgeId,
      'title': title,
      'description': description,
      'unlocked': unlocked,
      'currentProgress': currentProgress,
      'targetProgress': targetProgress,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RewardBadgeStatusImpl extends RewardBadgeStatus {
  _RewardBadgeStatusImpl({
    required String badgeId,
    required String title,
    required String description,
    required bool unlocked,
    required int currentProgress,
    required int targetProgress,
  }) : super._(
         badgeId: badgeId,
         title: title,
         description: description,
         unlocked: unlocked,
         currentProgress: currentProgress,
         targetProgress: targetProgress,
       );

  /// Returns a shallow copy of this [RewardBadgeStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardBadgeStatus copyWith({
    String? badgeId,
    String? title,
    String? description,
    bool? unlocked,
    int? currentProgress,
    int? targetProgress,
  }) {
    return RewardBadgeStatus(
      badgeId: badgeId ?? this.badgeId,
      title: title ?? this.title,
      description: description ?? this.description,
      unlocked: unlocked ?? this.unlocked,
      currentProgress: currentProgress ?? this.currentProgress,
      targetProgress: targetProgress ?? this.targetProgress,
    );
  }
}
