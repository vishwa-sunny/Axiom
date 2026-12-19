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

abstract class RewardLedgerEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['awardedAt']),
    );
  }

  static final t = RewardLedgerEntryTable();

  static const db = RewardLedgerEntryRepository._();

  @override
  int? id;

  int profileId;

  int rideRequestId;

  int points;

  String tripDate;

  String reason;

  DateTime awardedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RewardLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RewardLedgerEntryInclude include() {
    return RewardLedgerEntryInclude._();
  }

  static RewardLedgerEntryIncludeList includeList({
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    RewardLedgerEntryInclude? include,
  }) {
    return RewardLedgerEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RewardLedgerEntryUpdateTable
    extends _is.UpdateTable<RewardLedgerEntryTable> {
  RewardLedgerEntryUpdateTable(super.table);

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<int, int> rideRequestId(int value) => _is.ColumnValue(
    table.rideRequestId,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<String, String> tripDate(String value) => _is.ColumnValue(
    table.tripDate,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> awardedAt(DateTime value) =>
      _is.ColumnValue(
        table.awardedAt,
        value,
      );
}

class RewardLedgerEntryTable extends _is.Table<int?> {
  RewardLedgerEntryTable({super.tableRelation})
    : super(tableName: 'reward_ledger_entry') {
    updateTable = RewardLedgerEntryUpdateTable(this);
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    rideRequestId = _is.ColumnInt(
      'rideRequestId',
      this,
    );
    points = _is.ColumnInt(
      'points',
      this,
    );
    tripDate = _is.ColumnString(
      'tripDate',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    awardedAt = _is.ColumnDateTime(
      'awardedAt',
      this,
      hasDefault: true,
    );
  }

  late final RewardLedgerEntryUpdateTable updateTable;

  late final _is.ColumnInt profileId;

  late final _is.ColumnInt rideRequestId;

  late final _is.ColumnInt points;

  late final _is.ColumnString tripDate;

  late final _is.ColumnString reason;

  late final _is.ColumnDateTime awardedAt;

  @override
  List<_is.Column> get columns => [
    id,
    profileId,
    rideRequestId,
    points,
    tripDate,
    reason,
    awardedAt,
  ];
}

class RewardLedgerEntryInclude extends _is.IncludeObject {
  RewardLedgerEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RewardLedgerEntry.t;
}

class RewardLedgerEntryIncludeList extends _is.IncludeList {
  RewardLedgerEntryIncludeList._({
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RewardLedgerEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RewardLedgerEntry.t;
}

class RewardLedgerEntryRepository {
  const RewardLedgerEntryRepository._();

  /// Returns a list of [RewardLedgerEntry]s matching the given query parameters.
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
  Future<List<RewardLedgerEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RewardLedgerEntry>(
      where: where?.call(RewardLedgerEntry.t),
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RewardLedgerEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RewardLedgerEntry.t`.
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
  _ida.Stream<List<RewardLedgerEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RewardLedgerEntry>(
      where: where?.call(RewardLedgerEntry.t),
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RewardLedgerEntry] matching the given query parameters.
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
  Future<RewardLedgerEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RewardLedgerEntry>(
      where: where?.call(RewardLedgerEntry.t),
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RewardLedgerEntry] by its [id] or null if no such row exists.
  Future<RewardLedgerEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RewardLedgerEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RewardLedgerEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [RewardLedgerEntry]s will have their `id` fields set.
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
  Future<List<RewardLedgerEntry>> insert(
    _is.DatabaseSession session,
    List<RewardLedgerEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RewardLedgerEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RewardLedgerEntry] and returns the inserted row.
  ///
  /// The returned [RewardLedgerEntry] will have its `id` field set.
  Future<RewardLedgerEntry> insertRow(
    _is.DatabaseSession session,
    RewardLedgerEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RewardLedgerEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RewardLedgerEntry]s in the list and returns the resulting rows.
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
  /// The returned [RewardLedgerEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardLedgerEntry>> upsert(
    _is.DatabaseSession session,
    List<RewardLedgerEntry> rows, {
    required _is.ColumnSelections<RewardLedgerEntryTable> conflictColumns,
    _is.ColumnSelections<RewardLedgerEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RewardLedgerEntry>(
      rows,
      conflictColumns: conflictColumns(RewardLedgerEntry.t),
      updateColumns: updateColumns?.call(RewardLedgerEntry.t),
      updateWhere: updateWhere?.call(RewardLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RewardLedgerEntry] and returns the resulting row.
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
  /// The returned [RewardLedgerEntry] will have its `id` field set.
  Future<RewardLedgerEntry?> upsertRow(
    _is.DatabaseSession session,
    RewardLedgerEntry row, {
    required _is.ColumnSelections<RewardLedgerEntryTable> conflictColumns,
    _is.ColumnSelections<RewardLedgerEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RewardLedgerEntry>(
      row,
      conflictColumns: conflictColumns(RewardLedgerEntry.t),
      updateColumns: updateColumns?.call(RewardLedgerEntry.t),
      updateWhere: updateWhere?.call(RewardLedgerEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [RewardLedgerEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardLedgerEntry>> update(
    _is.DatabaseSession session,
    List<RewardLedgerEntry> rows, {
    _is.ColumnSelections<RewardLedgerEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RewardLedgerEntry>(
      rows,
      columns: columns?.call(RewardLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RewardLedgerEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RewardLedgerEntry> updateRow(
    _is.DatabaseSession session,
    RewardLedgerEntry row, {
    _is.ColumnSelections<RewardLedgerEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RewardLedgerEntry>(
      row,
      columns: columns?.call(RewardLedgerEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RewardLedgerEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RewardLedgerEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RewardLedgerEntryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RewardLedgerEntry>(
      id,
      columnValues: columnValues(RewardLedgerEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RewardLedgerEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardLedgerEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RewardLedgerEntryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RewardLedgerEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RewardLedgerEntry>(
      columnValues: columnValues(RewardLedgerEntry.t.updateTable),
      where: where(RewardLedgerEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RewardLedgerEntry]s in the list and returns the deleted rows.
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
  Future<List<RewardLedgerEntry>> delete(
    _is.DatabaseSession session,
    List<RewardLedgerEntry> rows, {
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RewardLedgerEntry>(
      rows,
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RewardLedgerEntry].
  Future<RewardLedgerEntry> deleteRow(
    _is.DatabaseSession session,
    RewardLedgerEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RewardLedgerEntry>(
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
  Future<List<RewardLedgerEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardLedgerEntryTable> where,
    _is.OrderByBuilder<RewardLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<RewardLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RewardLedgerEntry>(
      where: where(RewardLedgerEntry.t),
      orderBy: orderBy?.call(RewardLedgerEntry.t),
      orderByList: orderByList?.call(RewardLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardLedgerEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RewardLedgerEntry>(
      where: where?.call(RewardLedgerEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RewardLedgerEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardLedgerEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RewardLedgerEntry>(
      where: where(RewardLedgerEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
