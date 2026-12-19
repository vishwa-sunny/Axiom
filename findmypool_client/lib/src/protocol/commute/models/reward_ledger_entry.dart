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

abstract class RewardLedgerEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardLedgerEntry._({
    this.id,
    required this.profileId,
    required this.rideRequestId,
    required this.points,
    required this.tripDate,
    required this.reason,
    DateTime? awardedAt,
  }) : awardedAt = awardedAt ?? DateTime.now();

  factory RewardLedgerEntry({
    int? id,
    required int profileId,
    required int rideRequestId,
    required int points,
    required String tripDate,
    required String reason,
    DateTime? awardedAt,
  }) = _RewardLedgerEntryImpl;

  factory RewardLedgerEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardLedgerEntry(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      rideRequestId: jsonSerialization['rideRequestId'] as int,
      points: jsonSerialization['points'] as int,
      tripDate: jsonSerialization['tripDate'] as String,
      reason: jsonSerialization['reason'] as String,
      awardedAt: jsonSerialization['awardedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['awardedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int profileId;

  int rideRequestId;

  int points;

  String tripDate;

  String reason;

  DateTime awardedAt;

  /// Returns a shallow copy of this [RewardLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardLedgerEntry copyWith({
    int? id,
    int? profileId,
    int? rideRequestId,
    int? points,
    String? tripDate,
    String? reason,
    DateTime? awardedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardLedgerEntry',
      if (id != null) 'id': id,
      'profileId': profileId,
      'rideRequestId': rideRequestId,
      'points': points,
      'tripDate': tripDate,
      'reason': reason,
      'awardedAt': awardedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardLedgerEntry',
      if (id != null) 'id': id,
      'profileId': profileId,
      'rideRequestId': rideRequestId,
      'points': points,
      'tripDate': tripDate,
      'reason': reason,
      'awardedAt': awardedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardLedgerEntryImpl extends RewardLedgerEntry {
  _RewardLedgerEntryImpl({
    int? id,
    required int profileId,
    required int rideRequestId,
    required int points,
    required String tripDate,
    required String reason,
    DateTime? awardedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         rideRequestId: rideRequestId,
         points: points,
         tripDate: tripDate,
         reason: reason,
         awardedAt: awardedAt,
       );

  /// Returns a shallow copy of this [RewardLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardLedgerEntry copyWith({
    Object? id = _Undefined,
    int? profileId,
    int? rideRequestId,
    int? points,
    String? tripDate,
    String? reason,
    DateTime? awardedAt,
  }) {
    return RewardLedgerEntry(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      rideRequestId: rideRequestId ?? this.rideRequestId,
      points: points ?? this.points,
      tripDate: tripDate ?? this.tripDate,
      reason: reason ?? this.reason,
      awardedAt: awardedAt ?? this.awardedAt,
    );
  }
}
