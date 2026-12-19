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

abstract class NearbyStopPair
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NearbyStopPair._({
    this.id,
    required this.campusId,
    required this.stopName,
    required this.nearbyStopName,
    required this.note,
    bool? isDemo,
  }) : isDemo = isDemo ?? true;

  factory NearbyStopPair({
    int? id,
    required int campusId,
    required String stopName,
    required String nearbyStopName,
    required String note,
    bool? isDemo,
  }) = _NearbyStopPairImpl;

  factory NearbyStopPair.fromJson(Map<String, dynamic> jsonSerialization) {
    return NearbyStopPair(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      stopName: jsonSerialization['stopName'] as String,
      nearbyStopName: jsonSerialization['nearbyStopName'] as String,
      note: jsonSerialization['note'] as String,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
    );
  }

  static final t = NearbyStopPairTable();

  static const db = NearbyStopPairRepository._();

  @override
  int? id;

  int campusId;

  String stopName;

  String nearbyStopName;

  String note;

  bool isDemo;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NearbyStopPair]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NearbyStopPair copyWith({
    int? id,
    int? campusId,
    String? stopName,
    String? nearbyStopName,
    String? note,
    bool? isDemo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearbyStopPair',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'nearbyStopName': nearbyStopName,
      'note': note,
      'isDemo': isDemo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearbyStopPair',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'nearbyStopName': nearbyStopName,
      'note': note,
      'isDemo': isDemo,
    };
  }

  static NearbyStopPairInclude include() {
    return NearbyStopPairInclude._();
  }

  static NearbyStopPairIncludeList includeList({
    _is.WhereExpressionBuilder<NearbyStopPairTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    NearbyStopPairInclude? include,
  }) {
    return NearbyStopPairIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NearbyStopPairImpl extends NearbyStopPair {
  _NearbyStopPairImpl({
    int? id,
    required int campusId,
    required String stopName,
    required String nearbyStopName,
    required String note,
    bool? isDemo,
  }) : super._(
         id: id,
         campusId: campusId,
         stopName: stopName,
         nearbyStopName: nearbyStopName,
         note: note,
         isDemo: isDemo,
       );

  /// Returns a shallow copy of this [NearbyStopPair]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NearbyStopPair copyWith({
    Object? id = _Undefined,
    int? campusId,
    String? stopName,
    String? nearbyStopName,
    String? note,
    bool? isDemo,
  }) {
    return NearbyStopPair(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      stopName: stopName ?? this.stopName,
      nearbyStopName: nearbyStopName ?? this.nearbyStopName,
      note: note ?? this.note,
      isDemo: isDemo ?? this.isDemo,
    );
  }
}

class NearbyStopPairUpdateTable extends _is.UpdateTable<NearbyStopPairTable> {
  NearbyStopPairUpdateTable(super.table);

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<String, String> stopName(String value) => _is.ColumnValue(
    table.stopName,
    value,
  );

  _is.ColumnValue<String, String> nearbyStopName(String value) =>
      _is.ColumnValue(
        table.nearbyStopName,
        value,
      );

  _is.ColumnValue<String, String> note(String value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<bool, bool> isDemo(bool value) => _is.ColumnValue(
    table.isDemo,
    value,
  );
}

class NearbyStopPairTable extends _is.Table<int?> {
  NearbyStopPairTable({super.tableRelation})
    : super(tableName: 'nearby_stop_pair') {
    updateTable = NearbyStopPairUpdateTable(this);
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    stopName = _is.ColumnString(
      'stopName',
      this,
    );
    nearbyStopName = _is.ColumnString(
      'nearbyStopName',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    isDemo = _is.ColumnBool(
      'isDemo',
      this,
      hasDefault: true,
    );
  }

  late final NearbyStopPairUpdateTable updateTable;

  late final _is.ColumnInt campusId;

  late final _is.ColumnString stopName;

  late final _is.ColumnString nearbyStopName;

  late final _is.ColumnString note;

  late final _is.ColumnBool isDemo;

  @override
  List<_is.Column> get columns => [
    id,
    campusId,
    stopName,
    nearbyStopName,
    note,
    isDemo,
  ];
}

class NearbyStopPairInclude extends _is.IncludeObject {
  NearbyStopPairInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NearbyStopPair.t;
}

class NearbyStopPairIncludeList extends _is.IncludeList {
  NearbyStopPairIncludeList._({
    _is.WhereExpressionBuilder<NearbyStopPairTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NearbyStopPair.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NearbyStopPair.t;
}

class NearbyStopPairRepository {
  const NearbyStopPairRepository._();

  /// Returns a list of [NearbyStopPair]s matching the given query parameters.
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
  Future<List<NearbyStopPair>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NearbyStopPairTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NearbyStopPair>(
      where: where?.call(NearbyStopPair.t),
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NearbyStopPair]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NearbyStopPair.t`.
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
  _ida.Stream<List<NearbyStopPair>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NearbyStopPairTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NearbyStopPair>(
      where: where?.call(NearbyStopPair.t),
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NearbyStopPair] matching the given query parameters.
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
  Future<NearbyStopPair?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NearbyStopPairTable>? where,
    int? offset,
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NearbyStopPair>(
      where: where?.call(NearbyStopPair.t),
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NearbyStopPair] by its [id] or null if no such row exists.
  Future<NearbyStopPair?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NearbyStopPair>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NearbyStopPair]s in the list and returns the inserted rows.
  ///
  /// The returned [NearbyStopPair]s will have their `id` fields set.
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
  Future<List<NearbyStopPair>> insert(
    _is.DatabaseSession session,
    List<NearbyStopPair> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NearbyStopPair>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NearbyStopPair] and returns the inserted row.
  ///
  /// The returned [NearbyStopPair] will have its `id` field set.
  Future<NearbyStopPair> insertRow(
    _is.DatabaseSession session,
    NearbyStopPair row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NearbyStopPair>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NearbyStopPair]s in the list and returns the resulting rows.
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
  /// The returned [NearbyStopPair]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NearbyStopPair>> upsert(
    _is.DatabaseSession session,
    List<NearbyStopPair> rows, {
    required _is.ColumnSelections<NearbyStopPairTable> conflictColumns,
    _is.ColumnSelections<NearbyStopPairTable>? updateColumns,
    _is.WhereExpressionBuilder<NearbyStopPairTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NearbyStopPair>(
      rows,
      conflictColumns: conflictColumns(NearbyStopPair.t),
      updateColumns: updateColumns?.call(NearbyStopPair.t),
      updateWhere: updateWhere?.call(NearbyStopPair.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NearbyStopPair] and returns the resulting row.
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
  /// The returned [NearbyStopPair] will have its `id` field set.
  Future<NearbyStopPair?> upsertRow(
    _is.DatabaseSession session,
    NearbyStopPair row, {
    required _is.ColumnSelections<NearbyStopPairTable> conflictColumns,
    _is.ColumnSelections<NearbyStopPairTable>? updateColumns,
    _is.WhereExpressionBuilder<NearbyStopPairTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NearbyStopPair>(
      row,
      conflictColumns: conflictColumns(NearbyStopPair.t),
      updateColumns: updateColumns?.call(NearbyStopPair.t),
      updateWhere: updateWhere?.call(NearbyStopPair.t),
      transaction: transaction,
    );
  }

  /// Updates all [NearbyStopPair]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NearbyStopPair>> update(
    _is.DatabaseSession session,
    List<NearbyStopPair> rows, {
    _is.ColumnSelections<NearbyStopPairTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NearbyStopPair>(
      rows,
      columns: columns?.call(NearbyStopPair.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NearbyStopPair]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NearbyStopPair> updateRow(
    _is.DatabaseSession session,
    NearbyStopPair row, {
    _is.ColumnSelections<NearbyStopPairTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NearbyStopPair>(
      row,
      columns: columns?.call(NearbyStopPair.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NearbyStopPair] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NearbyStopPair?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NearbyStopPairUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NearbyStopPair>(
      id,
      columnValues: columnValues(NearbyStopPair.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NearbyStopPair]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NearbyStopPair>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NearbyStopPairUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NearbyStopPairTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NearbyStopPair>(
      columnValues: columnValues(NearbyStopPair.t.updateTable),
      where: where(NearbyStopPair.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NearbyStopPair]s in the list and returns the deleted rows.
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
  Future<List<NearbyStopPair>> delete(
    _is.DatabaseSession session,
    List<NearbyStopPair> rows, {
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NearbyStopPair>(
      rows,
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NearbyStopPair].
  Future<NearbyStopPair> deleteRow(
    _is.DatabaseSession session,
    NearbyStopPair row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NearbyStopPair>(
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
  Future<List<NearbyStopPair>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NearbyStopPairTable> where,
    _is.OrderByBuilder<NearbyStopPairTable>? orderBy,
    _is.OrderByListBuilder<NearbyStopPairTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NearbyStopPair>(
      where: where(NearbyStopPair.t),
      orderBy: orderBy?.call(NearbyStopPair.t),
      orderByList: orderByList?.call(NearbyStopPair.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NearbyStopPairTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NearbyStopPair>(
      where: where?.call(NearbyStopPair.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NearbyStopPair] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NearbyStopPairTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NearbyStopPair>(
      where: where(NearbyStopPair.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
