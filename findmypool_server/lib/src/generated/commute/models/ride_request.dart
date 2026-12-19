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
import '../../commute/models/ride_request_status.dart' as _ixliyzs8;
import '../../commute/models/ride_type.dart' as _ingrm9q0;

abstract class RideRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideRequest._({
    this.id,
    required this.requestKey,
    required this.rideId,
    required this.riderProfileId,
    required this.driverProfileId,
    required this.riderName,
    required this.driverName,
    required this.campusId,
    required this.pickupStop,
    required this.dropStop,
    required this.pickupMinutes,
    required this.travelDay,
    required this.tripDate,
    required this.rideType,
    required this.status,
    bool? isAlternative,
    this.alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    this.completedAt,
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isAlternative = isAlternative ?? false,
       driverMarkedComplete = driverMarkedComplete ?? false,
       riderMarkedComplete = riderMarkedComplete ?? false,
       pointsAwarded = pointsAwarded ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideRequest({
    int? id,
    required String requestKey,
    required int rideId,
    required int riderProfileId,
    required int driverProfileId,
    required String riderName,
    required String driverName,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required String travelDay,
    required String tripDate,
    required _ingrm9q0.RideType rideType,
    required _ixliyzs8.RideRequestStatus status,
    bool? isAlternative,
    String? alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt,
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideRequestImpl;

  factory RideRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequest(
      id: jsonSerialization['id'] as int?,
      requestKey: jsonSerialization['requestKey'] as String,
      rideId: jsonSerialization['rideId'] as int,
      riderProfileId: jsonSerialization['riderProfileId'] as int,
      driverProfileId: jsonSerialization['driverProfileId'] as int,
      riderName: jsonSerialization['riderName'] as String,
      driverName: jsonSerialization['driverName'] as String,
      campusId: jsonSerialization['campusId'] as int,
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int,
      travelDay: jsonSerialization['travelDay'] as String,
      tripDate: jsonSerialization['tripDate'] as String,
      rideType: _ingrm9q0.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      status: _ixliyzs8.RideRequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      isAlternative: jsonSerialization['isAlternative'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isAlternative']),
      alternativeNote: jsonSerialization['alternativeNote'] as String?,
      driverMarkedComplete: jsonSerialization['driverMarkedComplete'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['driverMarkedComplete'],
            ),
      riderMarkedComplete: jsonSerialization['riderMarkedComplete'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['riderMarkedComplete'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      pointsAwarded: jsonSerialization['pointsAwarded'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['pointsAwarded']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RideRequestTable();

  static const db = RideRequestRepository._();

  @override
  int? id;

  String requestKey;

  int rideId;

  int riderProfileId;

  int driverProfileId;

  String riderName;

  String driverName;

  int campusId;

  String pickupStop;

  String dropStop;

  int pickupMinutes;

  String travelDay;

  String tripDate;

  _ingrm9q0.RideType rideType;

  _ixliyzs8.RideRequestStatus status;

  bool isAlternative;

  String? alternativeNote;

  bool driverMarkedComplete;

  bool riderMarkedComplete;

  DateTime? completedAt;

  bool pointsAwarded;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideRequest copyWith({
    int? id,
    String? requestKey,
    int? rideId,
    int? riderProfileId,
    int? driverProfileId,
    String? riderName,
    String? driverName,
    int? campusId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
    String? travelDay,
    String? tripDate,
    _ingrm9q0.RideType? rideType,
    _ixliyzs8.RideRequestStatus? status,
    bool? isAlternative,
    String? alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'rideId': rideId,
      'riderProfileId': riderProfileId,
      'driverProfileId': driverProfileId,
      'riderName': riderName,
      'driverName': driverName,
      'campusId': campusId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'pickupMinutes': pickupMinutes,
      'travelDay': travelDay,
      'tripDate': tripDate,
      'rideType': rideType.toJson(),
      'status': status.toJson(),
      'isAlternative': isAlternative,
      if (alternativeNote != null) 'alternativeNote': alternativeNote,
      'driverMarkedComplete': driverMarkedComplete,
      'riderMarkedComplete': riderMarkedComplete,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'requestKey': requestKey,
      'rideId': rideId,
      'riderProfileId': riderProfileId,
      'driverProfileId': driverProfileId,
      'riderName': riderName,
      'driverName': driverName,
      'campusId': campusId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'pickupMinutes': pickupMinutes,
      'travelDay': travelDay,
      'tripDate': tripDate,
      'rideType': rideType.toJson(),
      'status': status.toJson(),
      'isAlternative': isAlternative,
      if (alternativeNote != null) 'alternativeNote': alternativeNote,
      'driverMarkedComplete': driverMarkedComplete,
      'riderMarkedComplete': riderMarkedComplete,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideRequestInclude include() {
    return RideRequestInclude._();
  }

  static RideRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    RideRequestInclude? include,
  }) {
    return RideRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestImpl extends RideRequest {
  _RideRequestImpl({
    int? id,
    required String requestKey,
    required int rideId,
    required int riderProfileId,
    required int driverProfileId,
    required String riderName,
    required String driverName,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required String travelDay,
    required String tripDate,
    required _ingrm9q0.RideType rideType,
    required _ixliyzs8.RideRequestStatus status,
    bool? isAlternative,
    String? alternativeNote,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt,
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         requestKey: requestKey,
         rideId: rideId,
         riderProfileId: riderProfileId,
         driverProfileId: driverProfileId,
         riderName: riderName,
         driverName: driverName,
         campusId: campusId,
         pickupStop: pickupStop,
         dropStop: dropStop,
         pickupMinutes: pickupMinutes,
         travelDay: travelDay,
         tripDate: tripDate,
         rideType: rideType,
         status: status,
         isAlternative: isAlternative,
         alternativeNote: alternativeNote,
         driverMarkedComplete: driverMarkedComplete,
         riderMarkedComplete: riderMarkedComplete,
         completedAt: completedAt,
         pointsAwarded: pointsAwarded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideRequest copyWith({
    Object? id = _Undefined,
    String? requestKey,
    int? rideId,
    int? riderProfileId,
    int? driverProfileId,
    String? riderName,
    String? driverName,
    int? campusId,
    String? pickupStop,
    String? dropStop,
    int? pickupMinutes,
    String? travelDay,
    String? tripDate,
    _ingrm9q0.RideType? rideType,
    _ixliyzs8.RideRequestStatus? status,
    bool? isAlternative,
    Object? alternativeNote = _Undefined,
    bool? driverMarkedComplete,
    bool? riderMarkedComplete,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    bool? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideRequest(
      id: id is int? ? id : this.id,
      requestKey: requestKey ?? this.requestKey,
      rideId: rideId ?? this.rideId,
      riderProfileId: riderProfileId ?? this.riderProfileId,
      driverProfileId: driverProfileId ?? this.driverProfileId,
      riderName: riderName ?? this.riderName,
      driverName: driverName ?? this.driverName,
      campusId: campusId ?? this.campusId,
      pickupStop: pickupStop ?? this.pickupStop,
      dropStop: dropStop ?? this.dropStop,
      pickupMinutes: pickupMinutes ?? this.pickupMinutes,
      travelDay: travelDay ?? this.travelDay,
      tripDate: tripDate ?? this.tripDate,
      rideType: rideType ?? this.rideType,
      status: status ?? this.status,
      isAlternative: isAlternative ?? this.isAlternative,
      alternativeNote: alternativeNote is String?
          ? alternativeNote
          : this.alternativeNote,
      driverMarkedComplete: driverMarkedComplete ?? this.driverMarkedComplete,
      riderMarkedComplete: riderMarkedComplete ?? this.riderMarkedComplete,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideRequestUpdateTable extends _is.UpdateTable<RideRequestTable> {
  RideRequestUpdateTable(super.table);

  _is.ColumnValue<String, String> requestKey(String value) => _is.ColumnValue(
    table.requestKey,
    value,
  );

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> riderProfileId(int value) => _is.ColumnValue(
    table.riderProfileId,
    value,
  );

  _is.ColumnValue<int, int> driverProfileId(int value) => _is.ColumnValue(
    table.driverProfileId,
    value,
  );

  _is.ColumnValue<String, String> riderName(String value) => _is.ColumnValue(
    table.riderName,
    value,
  );

  _is.ColumnValue<String, String> driverName(String value) => _is.ColumnValue(
    table.driverName,
    value,
  );

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<String, String> pickupStop(String value) => _is.ColumnValue(
    table.pickupStop,
    value,
  );

  _is.ColumnValue<String, String> dropStop(String value) => _is.ColumnValue(
    table.dropStop,
    value,
  );

  _is.ColumnValue<int, int> pickupMinutes(int value) => _is.ColumnValue(
    table.pickupMinutes,
    value,
  );

  _is.ColumnValue<String, String> travelDay(String value) => _is.ColumnValue(
    table.travelDay,
    value,
  );

  _is.ColumnValue<String, String> tripDate(String value) => _is.ColumnValue(
    table.tripDate,
    value,
  );

  _is.ColumnValue<_ingrm9q0.RideType, _ingrm9q0.RideType> rideType(
    _ingrm9q0.RideType value,
  ) => _is.ColumnValue(
    table.rideType,
    value,
  );

  _is.ColumnValue<_ixliyzs8.RideRequestStatus, _ixliyzs8.RideRequestStatus>
  status(_ixliyzs8.RideRequestStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> isAlternative(bool value) => _is.ColumnValue(
    table.isAlternative,
    value,
  );

  _is.ColumnValue<String, String> alternativeNote(String? value) =>
      _is.ColumnValue(
        table.alternativeNote,
        value,
      );

  _is.ColumnValue<bool, bool> driverMarkedComplete(bool value) =>
      _is.ColumnValue(
        table.driverMarkedComplete,
        value,
      );

  _is.ColumnValue<bool, bool> riderMarkedComplete(bool value) =>
      _is.ColumnValue(
        table.riderMarkedComplete,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<bool, bool> pointsAwarded(bool value) => _is.ColumnValue(
    table.pointsAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RideRequestTable extends _is.Table<int?> {
  RideRequestTable({super.tableRelation}) : super(tableName: 'ride_request') {
    updateTable = RideRequestUpdateTable(this);
    requestKey = _is.ColumnString(
      'requestKey',
      this,
    );
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    riderProfileId = _is.ColumnInt(
      'riderProfileId',
      this,
    );
    driverProfileId = _is.ColumnInt(
      'driverProfileId',
      this,
    );
    riderName = _is.ColumnString(
      'riderName',
      this,
    );
    driverName = _is.ColumnString(
      'driverName',
      this,
    );
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    pickupStop = _is.ColumnString(
      'pickupStop',
      this,
    );
    dropStop = _is.ColumnString(
      'dropStop',
      this,
    );
    pickupMinutes = _is.ColumnInt(
      'pickupMinutes',
      this,
    );
    travelDay = _is.ColumnString(
      'travelDay',
      this,
    );
    tripDate = _is.ColumnString(
      'tripDate',
      this,
    );
    rideType = _is.ColumnEnum(
      'rideType',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    isAlternative = _is.ColumnBool(
      'isAlternative',
      this,
      hasDefault: true,
    );
    alternativeNote = _is.ColumnString(
      'alternativeNote',
      this,
    );
    driverMarkedComplete = _is.ColumnBool(
      'driverMarkedComplete',
      this,
      hasDefault: true,
    );
    riderMarkedComplete = _is.ColumnBool(
      'riderMarkedComplete',
      this,
      hasDefault: true,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    pointsAwarded = _is.ColumnBool(
      'pointsAwarded',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideRequestUpdateTable updateTable;

  late final _is.ColumnString requestKey;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt riderProfileId;

  late final _is.ColumnInt driverProfileId;

  late final _is.ColumnString riderName;

  late final _is.ColumnString driverName;

  late final _is.ColumnInt campusId;

  late final _is.ColumnString pickupStop;

  late final _is.ColumnString dropStop;

  late final _is.ColumnInt pickupMinutes;

  late final _is.ColumnString travelDay;

  late final _is.ColumnString tripDate;

  late final _is.ColumnEnum<_ingrm9q0.RideType> rideType;

  late final _is.ColumnEnum<_ixliyzs8.RideRequestStatus> status;

  late final _is.ColumnBool isAlternative;

  late final _is.ColumnString alternativeNote;

  late final _is.ColumnBool driverMarkedComplete;

  late final _is.ColumnBool riderMarkedComplete;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnBool pointsAwarded;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    requestKey,
    rideId,
    riderProfileId,
    driverProfileId,
    riderName,
    driverName,
    campusId,
    pickupStop,
    dropStop,
    pickupMinutes,
    travelDay,
    tripDate,
    rideType,
    status,
    isAlternative,
    alternativeNote,
    driverMarkedComplete,
    riderMarkedComplete,
    completedAt,
    pointsAwarded,
    createdAt,
    updatedAt,
  ];
}

class RideRequestInclude extends _is.IncludeObject {
  RideRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideRequest.t;
}

class RideRequestIncludeList extends _is.IncludeList {
  RideRequestIncludeList._({
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideRequest.t;
}

class RideRequestRepository {
  const RideRequestRepository._();

  /// Returns a list of [RideRequest]s matching the given query parameters.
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
  Future<List<RideRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideRequest.t`.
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
  _ida.Stream<List<RideRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideRequest] matching the given query parameters.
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
  Future<RideRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideRequest] by its [id] or null if no such row exists.
  Future<RideRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RideRequest]s will have their `id` fields set.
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
  Future<List<RideRequest>> insert(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideRequest] and returns the inserted row.
  ///
  /// The returned [RideRequest] will have its `id` field set.
  Future<RideRequest> insertRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideRequest]s in the list and returns the resulting rows.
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
  /// The returned [RideRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> upsert(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    required _is.ColumnSelections<RideRequestTable> conflictColumns,
    _is.ColumnSelections<RideRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideRequest>(
      rows,
      conflictColumns: conflictColumns(RideRequest.t),
      updateColumns: updateColumns?.call(RideRequest.t),
      updateWhere: updateWhere?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideRequest] and returns the resulting row.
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
  /// The returned [RideRequest] will have its `id` field set.
  Future<RideRequest?> upsertRow(
    _is.DatabaseSession session,
    RideRequest row, {
    required _is.ColumnSelections<RideRequestTable> conflictColumns,
    _is.ColumnSelections<RideRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideRequest>(
      row,
      conflictColumns: conflictColumns(RideRequest.t),
      updateColumns: updateColumns?.call(RideRequest.t),
      updateWhere: updateWhere?.call(RideRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> update(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.ColumnSelections<RideRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideRequest>(
      rows,
      columns: columns?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideRequest> updateRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.ColumnSelections<RideRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideRequest>(
      row,
      columns: columns?.call(RideRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideRequest>(
      id,
      columnValues: columnValues(RideRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideRequest>(
      columnValues: columnValues(RideRequest.t.updateTable),
      where: where(RideRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideRequest]s in the list and returns the deleted rows.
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
  Future<List<RideRequest>> delete(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideRequest>(
      rows,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideRequest].
  Future<RideRequest> deleteRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideRequest>(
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
  Future<List<RideRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideRequest>(
      where: where(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideRequest>(
      where: where?.call(RideRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideRequest>(
      where: where(RideRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
