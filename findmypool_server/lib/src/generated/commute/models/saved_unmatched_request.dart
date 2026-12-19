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
import 'package:findmypool_server/src/generated/protocol.dart' as _imemcak0;
import 'package:serverpod/serverpod.dart' as _is;
import '../../commute/models/ride_type.dart' as _ingrm9q0;

abstract class SavedUnmatchedRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SavedUnmatchedRequest._({
    this.id,
    required this.requestKey,
    required this.riderProfileId,
    required this.riderName,
    required this.campusId,
    required this.campusName,
    required this.pickupArea,
    required this.dropStop,
    required this.preferredStartMinutes,
    required this.preferredEndMinutes,
    required this.rideType,
    required this.travelDays,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SavedUnmatchedRequest({
    int? id,
    required String requestKey,
    required int riderProfileId,
    required String riderName,
    required int campusId,
    required String campusName,
    required String pickupArea,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ingrm9q0.RideType rideType,
    required List<String> travelDays,
    DateTime? createdAt,
  }) = _SavedUnmatchedRequestImpl;

  factory SavedUnmatchedRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SavedUnmatchedRequest(
      id: jsonSerialization['id'] as int?,
      requestKey: jsonSerialization['requestKey'] as String,
      riderProfileId: jsonSerialization['riderProfileId'] as int,
      riderName: jsonSerialization['riderName'] as String,
      campusId: jsonSerialization['campusId'] as int,
      campusName: jsonSerialization['campusName'] as String,
      pickupArea: jsonSerialization['pickupArea'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      preferredStartMinutes: jsonSerialization['preferredStartMinutes'] as int,
      preferredEndMinutes: jsonSerialization['preferredEndMinutes'] as int,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      travelDays: _imemcak0.Protocol().deserialize<List<String>>(
        jsonSerialization['travelDays'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SavedUnmatchedRequestTable();

  static const db = SavedUnmatchedRequestRepository._();

  @override
  int? id;

  String requestKey;

  int riderProfileId;

  String riderName;

  int campusId;

  String campusName;

  String pickupArea;

  String dropStop;

  int preferredStartMinutes;

  int preferredEndMinutes;

  _ingrm9q0.RideType rideType;

  List<String> travelDays;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SavedUnmatchedRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavedUnmatchedRequest copyWith({
    int? id,
    String? requestKey,
    int? riderProfileId,
    String? riderName,
    int? campusId,
    String? campusName,
    String? pickupArea,
    String? dropStop,
    int? preferredStartMinutes,
    int? preferredEndMinutes,
    _ingrm9q0.RideType? rideType,
    List<String>? travelDays,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedUnmatchedRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'riderProfileId': riderProfileId,
      'riderName': riderName,
      'campusId': campusId,
      'campusName': campusName,
      'pickupArea': pickupArea,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType.toJson(),
      'travelDays': travelDays.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedUnmatchedRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'riderProfileId': riderProfileId,
      'riderName': riderName,
      'campusId': campusId,
      'campusName': campusName,
      'pickupArea': pickupArea,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType.toJson(),
      'travelDays': travelDays.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static SavedUnmatchedRequestInclude include() {
    return SavedUnmatchedRequestInclude._();
  }

  static SavedUnmatchedRequestIncludeList includeList({
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    SavedUnmatchedRequestInclude? include,
  }) {
    return SavedUnmatchedRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedUnmatchedRequestImpl extends SavedUnmatchedRequest {
  _SavedUnmatchedRequestImpl({
    int? id,
    required String requestKey,
    required int riderProfileId,
    required String riderName,
    required int campusId,
    required String campusName,
    required String pickupArea,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ingrm9q0.RideType rideType,
    required List<String> travelDays,
    DateTime? createdAt,
  }) : super._(
         id: id,
         requestKey: requestKey,
         riderProfileId: riderProfileId,
         riderName: riderName,
         campusId: campusId,
         campusName: campusName,
         pickupArea: pickupArea,
         dropStop: dropStop,
         preferredStartMinutes: preferredStartMinutes,
         preferredEndMinutes: preferredEndMinutes,
         rideType: rideType,
         travelDays: travelDays,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedUnmatchedRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SavedUnmatchedRequest copyWith({
    Object? id = _Undefined,
    String? requestKey,
    int? riderProfileId,
    String? riderName,
    int? campusId,
    String? campusName,
    String? pickupArea,
    String? dropStop,
    int? preferredStartMinutes,
    int? preferredEndMinutes,
    _ingrm9q0.RideType? rideType,
    List<String>? travelDays,
    DateTime? createdAt,
  }) {
    return SavedUnmatchedRequest(
      id: id is int? ? id : this.id,
      requestKey: requestKey ?? this.requestKey,
      riderProfileId: riderProfileId ?? this.riderProfileId,
      riderName: riderName ?? this.riderName,
      campusId: campusId ?? this.campusId,
      campusName: campusName ?? this.campusName,
      pickupArea: pickupArea ?? this.pickupArea,
      dropStop: dropStop ?? this.dropStop,
      preferredStartMinutes:
          preferredStartMinutes ?? this.preferredStartMinutes,
      preferredEndMinutes: preferredEndMinutes ?? this.preferredEndMinutes,
      rideType: rideType ?? this.rideType,
      travelDays: travelDays ?? this.travelDays.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SavedUnmatchedRequestUpdateTable
    extends _is.UpdateTable<SavedUnmatchedRequestTable> {
  SavedUnmatchedRequestUpdateTable(super.table);

  _is.ColumnValue<String, String> requestKey(String value) => _is.ColumnValue(
    table.requestKey,
    value,
  );

  _is.ColumnValue<int, int> riderProfileId(int value) => _is.ColumnValue(
    table.riderProfileId,
    value,
  );

  _is.ColumnValue<String, String> riderName(String value) => _is.ColumnValue(
    table.riderName,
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

  _is.ColumnValue<String, String> pickupArea(String value) => _is.ColumnValue(
    table.pickupArea,
    value,
  );

  _is.ColumnValue<String, String> dropStop(String value) => _is.ColumnValue(
    table.dropStop,
    value,
  );

  _is.ColumnValue<int, int> preferredStartMinutes(int value) => _is.ColumnValue(
    table.preferredStartMinutes,
    value,
  );

  _is.ColumnValue<int, int> preferredEndMinutes(int value) => _is.ColumnValue(
    table.preferredEndMinutes,
    value,
  );

  _is.ColumnValue<_ingrm9q0.RideType, _ingrm9q0.RideType> rideType(
    _ingrm9q0.RideType value,
  ) => _is.ColumnValue(
    table.rideType,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> travelDays(List<String> value) =>
      _is.ColumnValue(
        table.travelDays,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SavedUnmatchedRequestTable extends _is.Table<int?> {
  SavedUnmatchedRequestTable({super.tableRelation})
    : super(tableName: 'saved_unmatched_request') {
    updateTable = SavedUnmatchedRequestUpdateTable(this);
    requestKey = _is.ColumnString(
      'requestKey',
      this,
    );
    riderProfileId = _is.ColumnInt(
      'riderProfileId',
      this,
    );
    riderName = _is.ColumnString(
      'riderName',
      this,
    );
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    campusName = _is.ColumnString(
      'campusName',
      this,
    );
    pickupArea = _is.ColumnString(
      'pickupArea',
      this,
    );
    dropStop = _is.ColumnString(
      'dropStop',
      this,
    );
    preferredStartMinutes = _is.ColumnInt(
      'preferredStartMinutes',
      this,
    );
    preferredEndMinutes = _is.ColumnInt(
      'preferredEndMinutes',
      this,
    );
    rideType = _is.ColumnEnum(
      'rideType',
      this,
      _is.EnumSerialization.byName,
    );
    travelDays = _is.ColumnSerializable<List<String>>(
      'travelDays',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SavedUnmatchedRequestUpdateTable updateTable;

  late final _is.ColumnString requestKey;

  late final _is.ColumnInt riderProfileId;

  late final _is.ColumnString riderName;

  late final _is.ColumnInt campusId;

  late final _is.ColumnString campusName;

  late final _is.ColumnString pickupArea;

  late final _is.ColumnString dropStop;

  late final _is.ColumnInt preferredStartMinutes;

  late final _is.ColumnInt preferredEndMinutes;

  late final _is.ColumnEnum<_ingrm9q0.RideType> rideType;

  late final _is.ColumnSerializable<List<String>> travelDays;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    requestKey,
    riderProfileId,
    riderName,
    campusId,
    campusName,
    pickupArea,
    dropStop,
    preferredStartMinutes,
    preferredEndMinutes,
    rideType,
    travelDays,
    createdAt,
  ];
}

class SavedUnmatchedRequestInclude extends _is.IncludeObject {
  SavedUnmatchedRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SavedUnmatchedRequest.t;
}

class SavedUnmatchedRequestIncludeList extends _is.IncludeList {
  SavedUnmatchedRequestIncludeList._({
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SavedUnmatchedRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SavedUnmatchedRequest.t;
}

class SavedUnmatchedRequestRepository {
  const SavedUnmatchedRequestRepository._();

  /// Returns a list of [SavedUnmatchedRequest]s matching the given query parameters.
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
  Future<List<SavedUnmatchedRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SavedUnmatchedRequest>(
      where: where?.call(SavedUnmatchedRequest.t),
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SavedUnmatchedRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SavedUnmatchedRequest.t`.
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
  _ida.Stream<List<SavedUnmatchedRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SavedUnmatchedRequest>(
      where: where?.call(SavedUnmatchedRequest.t),
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SavedUnmatchedRequest] matching the given query parameters.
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
  Future<SavedUnmatchedRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SavedUnmatchedRequest>(
      where: where?.call(SavedUnmatchedRequest.t),
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SavedUnmatchedRequest] by its [id] or null if no such row exists.
  Future<SavedUnmatchedRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SavedUnmatchedRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SavedUnmatchedRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [SavedUnmatchedRequest]s will have their `id` fields set.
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
  Future<List<SavedUnmatchedRequest>> insert(
    _is.DatabaseSession session,
    List<SavedUnmatchedRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SavedUnmatchedRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SavedUnmatchedRequest] and returns the inserted row.
  ///
  /// The returned [SavedUnmatchedRequest] will have its `id` field set.
  Future<SavedUnmatchedRequest> insertRow(
    _is.DatabaseSession session,
    SavedUnmatchedRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SavedUnmatchedRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SavedUnmatchedRequest]s in the list and returns the resulting rows.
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
  /// The returned [SavedUnmatchedRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedUnmatchedRequest>> upsert(
    _is.DatabaseSession session,
    List<SavedUnmatchedRequest> rows, {
    required _is.ColumnSelections<SavedUnmatchedRequestTable> conflictColumns,
    _is.ColumnSelections<SavedUnmatchedRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SavedUnmatchedRequest>(
      rows,
      conflictColumns: conflictColumns(SavedUnmatchedRequest.t),
      updateColumns: updateColumns?.call(SavedUnmatchedRequest.t),
      updateWhere: updateWhere?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SavedUnmatchedRequest] and returns the resulting row.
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
  /// The returned [SavedUnmatchedRequest] will have its `id` field set.
  Future<SavedUnmatchedRequest?> upsertRow(
    _is.DatabaseSession session,
    SavedUnmatchedRequest row, {
    required _is.ColumnSelections<SavedUnmatchedRequestTable> conflictColumns,
    _is.ColumnSelections<SavedUnmatchedRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SavedUnmatchedRequest>(
      row,
      conflictColumns: conflictColumns(SavedUnmatchedRequest.t),
      updateColumns: updateColumns?.call(SavedUnmatchedRequest.t),
      updateWhere: updateWhere?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [SavedUnmatchedRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedUnmatchedRequest>> update(
    _is.DatabaseSession session,
    List<SavedUnmatchedRequest> rows, {
    _is.ColumnSelections<SavedUnmatchedRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SavedUnmatchedRequest>(
      rows,
      columns: columns?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SavedUnmatchedRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SavedUnmatchedRequest> updateRow(
    _is.DatabaseSession session,
    SavedUnmatchedRequest row, {
    _is.ColumnSelections<SavedUnmatchedRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SavedUnmatchedRequest>(
      row,
      columns: columns?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SavedUnmatchedRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SavedUnmatchedRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SavedUnmatchedRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SavedUnmatchedRequest>(
      id,
      columnValues: columnValues(SavedUnmatchedRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SavedUnmatchedRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedUnmatchedRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SavedUnmatchedRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SavedUnmatchedRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SavedUnmatchedRequest>(
      columnValues: columnValues(SavedUnmatchedRequest.t.updateTable),
      where: where(SavedUnmatchedRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SavedUnmatchedRequest]s in the list and returns the deleted rows.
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
  Future<List<SavedUnmatchedRequest>> delete(
    _is.DatabaseSession session,
    List<SavedUnmatchedRequest> rows, {
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SavedUnmatchedRequest>(
      rows,
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SavedUnmatchedRequest].
  Future<SavedUnmatchedRequest> deleteRow(
    _is.DatabaseSession session,
    SavedUnmatchedRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SavedUnmatchedRequest>(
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
  Future<List<SavedUnmatchedRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedUnmatchedRequestTable> where,
    _is.OrderByBuilder<SavedUnmatchedRequestTable>? orderBy,
    _is.OrderByListBuilder<SavedUnmatchedRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SavedUnmatchedRequest>(
      where: where(SavedUnmatchedRequest.t),
      orderBy: orderBy?.call(SavedUnmatchedRequest.t),
      orderByList: orderByList?.call(SavedUnmatchedRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedUnmatchedRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SavedUnmatchedRequest>(
      where: where?.call(SavedUnmatchedRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SavedUnmatchedRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedUnmatchedRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SavedUnmatchedRequest>(
      where: where(SavedUnmatchedRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
