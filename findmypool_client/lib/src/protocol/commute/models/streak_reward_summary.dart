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
import '../../commute/models/reward_badge_status.dart' as _i0h4vuv4;
import '../../commute/models/reward_ledger_entry.dart' as _i3ofpxuq;

abstract class StreakRewardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreakRewardSummary._({
    required this.profileId,
    required this.currentStreak,
    required this.longestStreak,
    required this.completedRideCount,
    this.mostRecentCompletedDate,
    required this.totalPoints,
    this.nextBadgeTitle,
    required this.nextBadgeCurrent,
    required this.nextBadgeTarget,
    required this.badges,
    required this.recentLedger,
    required this.timezoneLabel,
    required this.disclaimer,
  });

  factory StreakRewardSummary({
    required int profileId,
    required int currentStreak,
    required int longestStreak,
    required int completedRideCount,
    String? mostRecentCompletedDate,
    required int totalPoints,
    String? nextBadgeTitle,
    required int nextBadgeCurrent,
    required int nextBadgeTarget,
    required List<_i0h4vuv4.RewardBadgeStatus> badges,
    required List<_i3ofpxuq.RewardLedgerEntry> recentLedger,
    required String timezoneLabel,
    required String disclaimer,
  }) = _StreakRewardSummaryImpl;

  factory StreakRewardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreakRewardSummary(
      profileId: jsonSerialization['profileId'] as int,
      currentStreak: jsonSerialization['currentStreak'] as int,
      longestStreak: jsonSerialization['longestStreak'] as int,
      completedRideCount: jsonSerialization['completedRideCount'] as int,
      mostRecentCompletedDate:
          jsonSerialization['mostRecentCompletedDate'] as String?,
      totalPoints: jsonSerialization['totalPoints'] as int,
      nextBadgeTitle: jsonSerialization['nextBadgeTitle'] as String?,
      nextBadgeCurrent: jsonSerialization['nextBadgeCurrent'] as int,
      nextBadgeTarget: jsonSerialization['nextBadgeTarget'] as int,
      badges: _i0xf3kg4.Protocol()
          .deserialize<List<_i0h4vuv4.RewardBadgeStatus>>(
            jsonSerialization['badges'],
          ),
      recentLedger: _i0xf3kg4.Protocol()
          .deserialize<List<_i3ofpxuq.RewardLedgerEntry>>(
            jsonSerialization['recentLedger'],
          ),
      timezoneLabel: jsonSerialization['timezoneLabel'] as String,
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  int profileId;

  int currentStreak;

  int longestStreak;

  int completedRideCount;

  String? mostRecentCompletedDate;

  int totalPoints;

  String? nextBadgeTitle;

  int nextBadgeCurrent;

  int nextBadgeTarget;

  List<_i0h4vuv4.RewardBadgeStatus> badges;

  List<_i3ofpxuq.RewardLedgerEntry> recentLedger;

  String timezoneLabel;

  String disclaimer;

  /// Returns a shallow copy of this [StreakRewardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreakRewardSummary copyWith({
    int? profileId,
    int? currentStreak,
    int? longestStreak,
    int? completedRideCount,
    String? mostRecentCompletedDate,
    int? totalPoints,
    String? nextBadgeTitle,
    int? nextBadgeCurrent,
    int? nextBadgeTarget,
    List<_i0h4vuv4.RewardBadgeStatus>? badges,
    List<_i3ofpxuq.RewardLedgerEntry>? recentLedger,
    String? timezoneLabel,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreakRewardSummary',
      'profileId': profileId,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'completedRideCount': completedRideCount,
      if (mostRecentCompletedDate != null)
        'mostRecentCompletedDate': mostRecentCompletedDate,
      'totalPoints': totalPoints,
      if (nextBadgeTitle != null) 'nextBadgeTitle': nextBadgeTitle,
      'nextBadgeCurrent': nextBadgeCurrent,
      'nextBadgeTarget': nextBadgeTarget,
      'badges': badges.toJson(valueToJson: (v) => v.toJson()),
      'recentLedger': recentLedger.toJson(valueToJson: (v) => v.toJson()),
      'timezoneLabel': timezoneLabel,
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreakRewardSummary',
      'profileId': profileId,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'completedRideCount': completedRideCount,
      if (mostRecentCompletedDate != null)
        'mostRecentCompletedDate': mostRecentCompletedDate,
      'totalPoints': totalPoints,
      if (nextBadgeTitle != null) 'nextBadgeTitle': nextBadgeTitle,
      'nextBadgeCurrent': nextBadgeCurrent,
      'nextBadgeTarget': nextBadgeTarget,
      'badges': badges.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recentLedger': recentLedger.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'timezoneLabel': timezoneLabel,
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreakRewardSummaryImpl extends StreakRewardSummary {
  _StreakRewardSummaryImpl({
    required int profileId,
    required int currentStreak,
    required int longestStreak,
    required int completedRideCount,
    String? mostRecentCompletedDate,
    required int totalPoints,
    String? nextBadgeTitle,
    required int nextBadgeCurrent,
    required int nextBadgeTarget,
    required List<_i0h4vuv4.RewardBadgeStatus> badges,
    required List<_i3ofpxuq.RewardLedgerEntry> recentLedger,
    required String timezoneLabel,
    required String disclaimer,
  }) : super._(
         profileId: profileId,
         currentStreak: currentStreak,
         longestStreak: longestStreak,
         completedRideCount: completedRideCount,
         mostRecentCompletedDate: mostRecentCompletedDate,
         totalPoints: totalPoints,
         nextBadgeTitle: nextBadgeTitle,
         nextBadgeCurrent: nextBadgeCurrent,
         nextBadgeTarget: nextBadgeTarget,
         badges: badges,
         recentLedger: recentLedger,
         timezoneLabel: timezoneLabel,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [StreakRewardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreakRewardSummary copyWith({
    int? profileId,
    int? currentStreak,
    int? longestStreak,
    int? completedRideCount,
    Object? mostRecentCompletedDate = _Undefined,
    int? totalPoints,
    Object? nextBadgeTitle = _Undefined,
    int? nextBadgeCurrent,
    int? nextBadgeTarget,
    List<_i0h4vuv4.RewardBadgeStatus>? badges,
    List<_i3ofpxuq.RewardLedgerEntry>? recentLedger,
    String? timezoneLabel,
    String? disclaimer,
  }) {
    return StreakRewardSummary(
      profileId: profileId ?? this.profileId,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      completedRideCount: completedRideCount ?? this.completedRideCount,
      mostRecentCompletedDate: mostRecentCompletedDate is String?
          ? mostRecentCompletedDate
          : this.mostRecentCompletedDate,
      totalPoints: totalPoints ?? this.totalPoints,
      nextBadgeTitle: nextBadgeTitle is String?
          ? nextBadgeTitle
          : this.nextBadgeTitle,
      nextBadgeCurrent: nextBadgeCurrent ?? this.nextBadgeCurrent,
      nextBadgeTarget: nextBadgeTarget ?? this.nextBadgeTarget,
      badges: badges ?? this.badges.map((e0) => e0.copyWith()).toList(),
      recentLedger:
          recentLedger ?? this.recentLedger.map((e0) => e0.copyWith()).toList(),
      timezoneLabel: timezoneLabel ?? this.timezoneLabel,
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
