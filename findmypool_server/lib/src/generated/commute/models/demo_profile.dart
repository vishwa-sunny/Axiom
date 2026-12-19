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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../../commute/models/ride_type.dart' as _ingrm9q0;
import '../../commute/models/user_role_mode.dart' as _isdhq44p;

abstract class DemoProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
    );
  }

  static final t = DemoProfileTable();

  static const db = DemoProfileRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DemoProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static DemoProfileInclude include() {
    return DemoProfileInclude._();
  }

  static DemoProfileIncludeList includeList({
    _is.WhereExpressionBuilder<DemoProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    DemoProfileInclude? include,
  }) {
    return DemoProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class DemoProfileUpdateTable extends _is.UpdateTable<DemoProfileTable> {
  DemoProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> demoKey(String value) => _is.ColumnValue(
    table.demoKey,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<_isdhq44p.UserRoleMode, _isdhq44p.UserRoleMode> roleMode(
    _isdhq44p.UserRoleMode value,
  ) => _is.ColumnValue(
    table.roleMode,
    value,
  );

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<String, String> campusName(String value) => _is.ColumnValue(
    table.campusName,
    value,
  );

  _is.ColumnValue<String, String> departmentLabel(String value) =>
      _is.ColumnValue(
        table.departmentLabel,
        value,
      );

  _is.ColumnValue<_ingrm9q0.RideType, _ingrm9q0.RideType> vehiclePreference(
    _ingrm9q0.RideType? value,
  ) => _is.ColumnValue(
    table.vehiclePreference,
    value,
  );

  _is.ColumnValue<String, String> avatarInitials(String value) =>
      _is.ColumnValue(
        table.avatarInitials,
        value,
      );

  _is.ColumnValue<String, String> accentHex(String value) => _is.ColumnValue(
    table.accentHex,
    value,
  );

  _is.ColumnValue<String, String> bioNote(String value) => _is.ColumnValue(
    table.bioNote,
    value,
  );

  _is.ColumnValue<bool, bool> isDemo(bool value) => _is.ColumnValue(
    table.isDemo,
    value,
  );
}

class DemoProfileTable extends _is.Table<int?> {
  DemoProfileTable({super.tableRelation}) : super(tableName: 'demo_profile') {
    updateTable = DemoProfileUpdateTable(this);
    demoKey = _is.ColumnString(
      'demoKey',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    roleMode = _is.ColumnEnum(
      'roleMode',
      this,
      _is.EnumSerialization.byName,
    );
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    campusName = _is.ColumnString(
      'campusName',
      this,
    );
    departmentLabel = _is.ColumnString(
      'departmentLabel',
      this,
    );
    vehiclePreference = _is.ColumnEnum(
      'vehiclePreference',
      this,
      _is.EnumSerialization.byName,
    );
    avatarInitials = _is.ColumnString(
      'avatarInitials',
      this,
    );
    accentHex = _is.ColumnString(
      'accentHex',
      this,
    );
    bioNote = _is.ColumnString(
      'bioNote',
      this,
    );
    isDemo = _is.ColumnBool(
      'isDemo',
      this,
      hasDefault: true,
    );
  }

  late final DemoProfileUpdateTable updateTable;

  late final _is.ColumnString demoKey;

  late final _is.ColumnString displayName;

  late final _is.ColumnEnum<_isdhq44p.UserRoleMode> roleMode;

  late final _is.ColumnInt campusId;

  late final _is.ColumnString campusName;

  late final _is.ColumnString departmentLabel;

  late final _is.ColumnEnum<_ingrm9q0.RideType> vehiclePreference;

  late final _is.ColumnString avatarInitials;

  late final _is.ColumnString accentHex;

  late final _is.ColumnString bioNote;

  late final _is.ColumnBool isDemo;

  @override
  List<_is.Column> get columns => [
    id,
    demoKey,
    displayName,
    roleMode,
    campusId,
    campusName,
    departmentLabel,
    vehiclePreference,
    avatarInitials,
    accentHex,
    bioNote,
    isDemo,
  ];
}

class DemoProfileInclude extends _is.IncludeObject {
  DemoProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DemoProfile.t;
}

class DemoProfileIncludeList extends _is.IncludeList {
  DemoProfileIncludeList._({
    _is.WhereExpressionBuilder<DemoProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DemoProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DemoProfile.t;
}

class DemoProfileRepository {
  const DemoProfileRepository._();

  /// Returns a list of [DemoProfile]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<DemoProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DemoProfile>(
      where: where?.call(DemoProfile.t),
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DemoProfile]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `DemoProfile.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<DemoProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DemoProfile>(
      where: where?.call(DemoProfile.t),
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DemoProfile] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<DemoProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DemoProfile>(
      where: where?.call(DemoProfile.t),
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DemoProfile] by its [id] or null if no such row exists.
  Future<DemoProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DemoProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DemoProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [DemoProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoProfile>> insert(
    _is.DatabaseSession session,
    List<DemoProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DemoProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DemoProfile] and returns the inserted row.
  ///
  /// The returned [DemoProfile] will have its `id` field set.
  Future<DemoProfile> insertRow(
    _is.DatabaseSession session,
    DemoProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DemoProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DemoProfile]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [DemoProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoProfile>> upsert(
    _is.DatabaseSession session,
    List<DemoProfile> rows, {
    required _is.ColumnSelections<DemoProfileTable> conflictColumns,
    _is.ColumnSelections<DemoProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<DemoProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DemoProfile>(
      rows,
      conflictColumns: conflictColumns(DemoProfile.t),
      updateColumns: updateColumns?.call(DemoProfile.t),
      updateWhere: updateWhere?.call(DemoProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DemoProfile] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [DemoProfile] will have its `id` field set.
  Future<DemoProfile?> upsertRow(
    _is.DatabaseSession session,
    DemoProfile row, {
    required _is.ColumnSelections<DemoProfileTable> conflictColumns,
    _is.ColumnSelections<DemoProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<DemoProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DemoProfile>(
      row,
      conflictColumns: conflictColumns(DemoProfile.t),
      updateColumns: updateColumns?.call(DemoProfile.t),
      updateWhere: updateWhere?.call(DemoProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [DemoProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoProfile>> update(
    _is.DatabaseSession session,
    List<DemoProfile> rows, {
    _is.ColumnSelections<DemoProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DemoProfile>(
      rows,
      columns: columns?.call(DemoProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DemoProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DemoProfile> updateRow(
    _is.DatabaseSession session,
    DemoProfile row, {
    _is.ColumnSelections<DemoProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DemoProfile>(
      row,
      columns: columns?.call(DemoProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DemoProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DemoProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DemoProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DemoProfile>(
      id,
      columnValues: columnValues(DemoProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DemoProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DemoProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DemoProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DemoProfile>(
      columnValues: columnValues(DemoProfile.t.updateTable),
      where: where(DemoProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DemoProfile]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoProfile>> delete(
    _is.DatabaseSession session,
    List<DemoProfile> rows, {
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DemoProfile>(
      rows,
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DemoProfile].
  Future<DemoProfile> deleteRow(
    _is.DatabaseSession session,
    DemoProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DemoProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DemoProfileTable> where,
    _is.OrderByBuilder<DemoProfileTable>? orderBy,
    _is.OrderByListBuilder<DemoProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DemoProfile>(
      where: where(DemoProfile.t),
      orderBy: orderBy?.call(DemoProfile.t),
      orderByList: orderByList?.call(DemoProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DemoProfile>(
      where: where?.call(DemoProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DemoProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DemoProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DemoProfile>(
      where: where(DemoProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
