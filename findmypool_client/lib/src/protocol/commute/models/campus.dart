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

abstract class Campus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Campus._({
    this.id,
    required this.code,
    required this.name,
    required this.city,
    bool? isDemo,
  }) : isDemo = isDemo ?? true;

  factory Campus({
    int? id,
    required String code,
    required String name,
    required String city,
    bool? isDemo,
  }) = _CampusImpl;

  factory Campus.fromJson(Map<String, dynamic> jsonSerialization) {
    return Campus(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      city: jsonSerialization['city'] as String,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String name;

  String city;

  bool isDemo;

  /// Returns a shallow copy of this [Campus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Campus copyWith({
    int? id,
    String? code,
    String? name,
    String? city,
    bool? isDemo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Campus',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'city': city,
      'isDemo': isDemo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Campus',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'city': city,
      'isDemo': isDemo,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusImpl extends Campus {
  _CampusImpl({
    int? id,
    required String code,
    required String name,
    required String city,
    bool? isDemo,
  }) : super._(
         id: id,
         code: code,
         name: name,
         city: city,
         isDemo: isDemo,
       );

  /// Returns a shallow copy of this [Campus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Campus copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? city,
    bool? isDemo,
  }) {
    return Campus(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      city: city ?? this.city,
      isDemo: isDemo ?? this.isDemo,
    );
  }
}
