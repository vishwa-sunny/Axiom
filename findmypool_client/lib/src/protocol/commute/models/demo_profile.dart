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
import '../../commute/models/ride_type.dart' as _ingrm9q0;
import '../../commute/models/user_role_mode.dart' as _isdhq44p;

abstract class DemoProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoProfile._({
    this.id,
    required this.demoKey,
    required this.displayName,
    required this.roleMode,
    required this.campusId,
    required this.campusName,
    required this.departmentLabel,
    this.vehiclePreference,
    required this.avatarInitials,
    required this.accentHex,
    required this.bioNote,
    bool? isDemo,
  }) : isDemo = isDemo ?? true;

  factory DemoProfile({
    int? id,
    required String demoKey,
    required String displayName,
    required _isdhq44p.UserRoleMode roleMode,
    required int campusId,
    required String campusName,
    required String departmentLabel,
    _ingrm9q0.RideType? vehiclePreference,
    required String avatarInitials,
    required String accentHex,
    required String bioNote,
    bool? isDemo,
  }) = _DemoProfileImpl;

  factory DemoProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoProfile(
      id: jsonSerialization['id'] as int?,
      demoKey: jsonSerialization['demoKey'] as String,
      displayName: jsonSerialization['displayName'] as String,
      roleMode: _isdhq44p.UserRoleMode.fromJson(
        (jsonSerialization['roleMode'] as String),
      ),
      campusId: jsonSerialization['campusId'] as int,
      campusName: jsonSerialization['campusName'] as String,
      departmentLabel: jsonSerialization['departmentLabel'] as String,
      vehiclePreference: jsonSerialization['vehiclePreference'] == null
          ? null
          : _ingrm9q0.RideType.fromJson(
              (jsonSerialization['vehiclePreference'] as String),
            ),
      avatarInitials: jsonSerialization['avatarInitials'] as String,
      accentHex: jsonSerialization['accentHex'] as String,
      bioNote: jsonSerialization['bioNote'] as String,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String demoKey;

  String displayName;

  _isdhq44p.UserRoleMode roleMode;

  int campusId;

  String campusName;

  String departmentLabel;

  _ingrm9q0.RideType? vehiclePreference;

  String avatarInitials;

  String accentHex;

  String bioNote;

  bool isDemo;

  /// Returns a shallow copy of this [DemoProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoProfile copyWith({
    int? id,
    String? demoKey,
    String? displayName,
    _isdhq44p.UserRoleMode? roleMode,
    int? campusId,
    String? campusName,
    String? departmentLabel,
    _ingrm9q0.RideType? vehiclePreference,
    String? avatarInitials,
    String? accentHex,
    String? bioNote,
    bool? isDemo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoProfile',
      if (id != null) 'id': id,
      'demoKey': demoKey,
      'displayName': displayName,
      'roleMode': roleMode.toJson(),
      'campusId': campusId,
      'campusName': campusName,
      'departmentLabel': departmentLabel,
      if (vehiclePreference != null)
        'vehiclePreference': vehiclePreference?.toJson(),
      'avatarInitials': avatarInitials,
      'accentHex': accentHex,
      'bioNote': bioNote,
      'isDemo': isDemo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoProfile',
      if (id != null) 'id': id,
      'demoKey': demoKey,
      'displayName': displayName,
      'roleMode': roleMode.toJson(),
      'campusId': campusId,
      'campusName': campusName,
      'departmentLabel': departmentLabel,
      if (vehiclePreference != null)
        'vehiclePreference': vehiclePreference?.toJson(),
      'avatarInitials': avatarInitials,
      'accentHex': accentHex,
      'bioNote': bioNote,
      'isDemo': isDemo,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DemoProfileImpl extends DemoProfile {
  _DemoProfileImpl({
    int? id,
    required String demoKey,
    required String displayName,
    required _isdhq44p.UserRoleMode roleMode,
    required int campusId,
    required String campusName,
    required String departmentLabel,
    _ingrm9q0.RideType? vehiclePreference,
    required String avatarInitials,
    required String accentHex,
    required String bioNote,
    bool? isDemo,
  }) : super._(
         id: id,
         demoKey: demoKey,
         displayName: displayName,
         roleMode: roleMode,
         campusId: campusId,
         campusName: campusName,
         departmentLabel: departmentLabel,
         vehiclePreference: vehiclePreference,
         avatarInitials: avatarInitials,
         accentHex: accentHex,
         bioNote: bioNote,
         isDemo: isDemo,
       );

  /// Returns a shallow copy of this [DemoProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoProfile copyWith({
    Object? id = _Undefined,
    String? demoKey,
    String? displayName,
    _isdhq44p.UserRoleMode? roleMode,
    int? campusId,
    String? campusName,
    String? departmentLabel,
    Object? vehiclePreference = _Undefined,
    String? avatarInitials,
    String? accentHex,
    String? bioNote,
    bool? isDemo,
  }) {
    return DemoProfile(
      id: id is int? ? id : this.id,
      demoKey: demoKey ?? this.demoKey,
      displayName: displayName ?? this.displayName,
      roleMode: roleMode ?? this.roleMode,
      campusId: campusId ?? this.campusId,
      campusName: campusName ?? this.campusName,
      departmentLabel: departmentLabel ?? this.departmentLabel,
      vehiclePreference: vehiclePreference is _ingrm9q0.RideType?
          ? vehiclePreference
          : this.vehiclePreference,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      accentHex: accentHex ?? this.accentHex,
      bioNote: bioNote ?? this.bioNote,
      isDemo: isDemo ?? this.isDemo,
    );
  }
}
