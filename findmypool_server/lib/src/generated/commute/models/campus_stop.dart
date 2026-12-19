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

abstract class CampusStop
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusStop._({
    this.id,
    required this.campusId,
    required this.stopName,
    required this.areaGroup,
    required this.sortOrder,
    bool? isDemo,
  }) : isDemo = isDemo ?? true;

  factory CampusStop({
    int? id,
    required int campusId,
    required String stopName,
    required String areaGroup,
    required int sortOrder,
    bool? isDemo,
  }) = _CampusStopImpl;

  factory CampusStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusStop(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      stopName: jsonSerialization['stopName'] as String,
      areaGroup: jsonSerialization['areaGroup'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
    );
  }

  static final t = CampusStopTable();

  static const db = CampusStopRepository._();

  @override
  int? id;

  int campusId;

  String stopName;

  String areaGroup;

  int sortOrder;

  bool isDemo;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusStop]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusStop copyWith({
    int? id,
    int? campusId,
    String? stopName,
    String? areaGroup,
    int? sortOrder,
    bool? isDemo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusStop',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'areaGroup': areaGroup,
      'sortOrder': sortOrder,
      'isDemo': isDemo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusStop',
      if (id != null) 'id': id,
      'campusId': campusId,
      'stopName': stopName,
      'areaGroup': areaGroup,
      'sortOrder': sortOrder,
      'isDemo': isDemo,
    };
  }

  static CampusStopInclude include() {
    return CampusStopInclude._();
  }

  static CampusStopIncludeList includeList({
    _is.WhereExpressionBuilder<CampusStopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    CampusStopInclude? include,
  }) {
    return CampusStopIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusStopImpl extends CampusStop {
  _CampusStopImpl({
    int? id,
    required int campusId,
    required String stopName,
    required String areaGroup,
    required int sortOrder,
    bool? isDemo,
  }) : super._(
         id: id,
         campusId: campusId,
         stopName: stopName,
         areaGroup: areaGroup,
         sortOrder: sortOrder,
         isDemo: isDemo,
       );

  /// Returns a shallow copy of this [CampusStop]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusStop copyWith({
    Object? id = _Undefined,
    int? campusId,
    String? stopName,
    String? areaGroup,
    int? sortOrder,
    bool? isDemo,
  }) {
    return CampusStop(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      stopName: stopName ?? this.stopName,
      areaGroup: areaGroup ?? this.areaGroup,
      sortOrder: sortOrder ?? this.sortOrder,
      isDemo: isDemo ?? this.isDemo,
    );
  }
}

class CampusStopUpdateTable extends _is.UpdateTable<CampusStopTable> {
  CampusStopUpdateTable(super.table);

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<String, String> stopName(String value) => _is.ColumnValue(
    table.stopName,
    value,
  );

  _is.ColumnValue<String, String> areaGroup(String value) => _is.ColumnValue(
    table.areaGroup,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );

  _is.ColumnValue<bool, bool> isDemo(bool value) => _is.ColumnValue(
    table.isDemo,
    value,
  );
}

class CampusStopTable extends _is.Table<int?> {
  CampusStopTable({super.tableRelation}) : super(tableName: 'campus_stop') {
    updateTable = CampusStopUpdateTable(this);
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    stopName = _is.ColumnString(
      'stopName',
      this,
    );
    areaGroup = _is.ColumnString(
      'areaGroup',
      this,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
    );
    isDemo = _is.ColumnBool(
      'isDemo',
      this,
      hasDefault: true,
    );
  }

  late final CampusStopUpdateTable updateTable;

  late final _is.ColumnInt campusId;

  late final _is.ColumnString stopName;

  late final _is.ColumnString areaGroup;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnBool isDemo;

  @override
  List<_is.Column> get columns => [
    id,
    campusId,
    stopName,
    areaGroup,
    sortOrder,
    isDemo,
  ];
}

class CampusStopInclude extends _is.IncludeObject {
  CampusStopInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusStop.t;
}

class CampusStopIncludeList extends _is.IncludeList {
  CampusStopIncludeList._({
    _is.WhereExpressionBuilder<CampusStopTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusStop.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusStop.t;
}

class CampusStopRepository {
  const CampusStopRepository._();

  /// Returns a list of [CampusStop]s matching the given query parameters.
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
  Future<List<CampusStop>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusStop>(
      where: where?.call(CampusStop.t),
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusStop]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusStop.t`.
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
  _ida.Stream<List<CampusStop>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusStop>(
      where: where?.call(CampusStop.t),
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusStop] matching the given query parameters.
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
  Future<CampusStop?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStopTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusStop>(
      where: where?.call(CampusStop.t),
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusStop] by its [id] or null if no such row exists.
  Future<CampusStop?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusStop>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusStop]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusStop]s will have their `id` fields set.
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
  Future<List<CampusStop>> insert(
    _is.DatabaseSession session,
    List<CampusStop> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusStop>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusStop] and returns the inserted row.
  ///
  /// The returned [CampusStop] will have its `id` field set.
  Future<CampusStop> insertRow(
    _is.DatabaseSession session,
    CampusStop row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusStop>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusStop]s in the list and returns the resulting rows.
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
  /// The returned [CampusStop]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusStop>> upsert(
    _is.DatabaseSession session,
    List<CampusStop> rows, {
    required _is.ColumnSelections<CampusStopTable> conflictColumns,
    _is.ColumnSelections<CampusStopTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusStopTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusStop>(
      rows,
      conflictColumns: conflictColumns(CampusStop.t),
      updateColumns: updateColumns?.call(CampusStop.t),
      updateWhere: updateWhere?.call(CampusStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusStop] and returns the resulting row.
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
  /// The returned [CampusStop] will have its `id` field set.
  Future<CampusStop?> upsertRow(
    _is.DatabaseSession session,
    CampusStop row, {
    required _is.ColumnSelections<CampusStopTable> conflictColumns,
    _is.ColumnSelections<CampusStopTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusStopTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusStop>(
      row,
      conflictColumns: conflictColumns(CampusStop.t),
      updateColumns: updateColumns?.call(CampusStop.t),
      updateWhere: updateWhere?.call(CampusStop.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusStop]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusStop>> update(
    _is.DatabaseSession session,
    List<CampusStop> rows, {
    _is.ColumnSelections<CampusStopTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusStop>(
      rows,
      columns: columns?.call(CampusStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusStop]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusStop> updateRow(
    _is.DatabaseSession session,
    CampusStop row, {
    _is.ColumnSelections<CampusStopTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusStop>(
      row,
      columns: columns?.call(CampusStop.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusStop] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusStop?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusStopUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusStop>(
      id,
      columnValues: columnValues(CampusStop.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusStop]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusStop>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusStopUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusStopTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusStop>(
      columnValues: columnValues(CampusStop.t.updateTable),
      where: where(CampusStop.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusStop]s in the list and returns the deleted rows.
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
  Future<List<CampusStop>> delete(
    _is.DatabaseSession session,
    List<CampusStop> rows, {
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusStop>(
      rows,
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusStop].
  Future<CampusStop> deleteRow(
    _is.DatabaseSession session,
    CampusStop row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusStop>(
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
  Future<List<CampusStop>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusStopTable> where,
    _is.OrderByBuilder<CampusStopTable>? orderBy,
    _is.OrderByListBuilder<CampusStopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusStop>(
      where: where(CampusStop.t),
      orderBy: orderBy?.call(CampusStop.t),
      orderByList: orderByList?.call(CampusStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusStopTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusStop>(
      where: where?.call(CampusStop.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusStop] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusStopTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusStop>(
      where: where(CampusStop.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
