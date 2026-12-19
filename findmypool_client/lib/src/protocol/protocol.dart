/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:findmypool_client/src/protocol/commute/models/area_demand_summary.dart'
    as _ibskujoq;
import 'package:findmypool_client/src/protocol/commute/models/campus.dart'
    as _ijl9iqkr;
import 'package:findmypool_client/src/protocol/commute/models/campus_stop.dart'
    as _i3rygcik;
import 'package:findmypool_client/src/protocol/commute/models/demo_profile.dart'
    as _ixzrooar;
import 'package:findmypool_client/src/protocol/commute/models/nearby_stop_pair.dart'
    as _iglji3ov;
import 'package:findmypool_client/src/protocol/commute/models/planner_day_entry.dart'
    as _io10kv74;
import 'package:findmypool_client/src/protocol/commute/models/ride_request.dart'
    as _ihgsvfrf;
import 'package:findmypool_client/src/protocol/commute/models/ride_with_stops.dart'
    as _ix0muwj6;
import 'package:findmypool_client/src/protocol/commute/models/saved_unmatched_request.dart'
    as _imo2p6wi;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'commute/models/area_demand_summary.dart' as _iu7ncuww;
import 'commute/models/campus.dart' as _i8aajt3o;
import 'commute/models/campus_stop.dart' as _ikas2yw6;
import 'commute/models/commute_exception.dart' as _itbzgtf7;
import 'commute/models/demo_profile.dart' as _iw9ouleb;
import 'commute/models/make_my_match_response.dart' as _icfctj5l;
import 'commute/models/match_kind.dart' as _irqlrtpw;
import 'commute/models/match_result.dart' as _izad39fo;
import 'commute/models/nearby_stop_pair.dart' as _igudjcg9;
import 'commute/models/offer_ride_input.dart' as _ien878kf;
import 'commute/models/planner_day_entry.dart' as _i020ob4w;
import 'commute/models/planner_day_status.dart' as _ikgxpvk8;
import 'commute/models/reward_badge_status.dart' as _im9914ky;
import 'commute/models/reward_ledger_entry.dart' as _i3clmct8;
import 'commute/models/ride.dart' as _i2f3eg1e;
import 'commute/models/ride_request.dart' as _iuwy5vcx;
import 'commute/models/ride_request_status.dart' as _ijplbbus;
import 'commute/models/ride_search_query.dart' as _idxwsvcb;
import 'commute/models/ride_search_response.dart' as _irej8b4m;
import 'commute/models/ride_stop.dart' as _iccohfzk;
import 'commute/models/ride_stop_input.dart' as _i9eygbcy;
import 'commute/models/ride_type.dart' as _i4zpyr45;
import 'commute/models/ride_with_stops.dart' as _ixtl7syg;
import 'commute/models/saved_unmatched_request.dart' as _im0un4pn;
import 'commute/models/streak_reward_summary.dart' as _i4o10e28;
import 'commute/models/user_role_mode.dart' as _iim0epvg;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'commute/models/area_demand_summary.dart';
export 'commute/models/campus.dart';
export 'commute/models/campus_stop.dart';
export 'commute/models/commute_exception.dart';
export 'commute/models/demo_profile.dart';
export 'commute/models/make_my_match_response.dart';
export 'commute/models/match_kind.dart';
export 'commute/models/match_result.dart';
export 'commute/models/nearby_stop_pair.dart';
export 'commute/models/offer_ride_input.dart';
export 'commute/models/planner_day_entry.dart';
export 'commute/models/planner_day_status.dart';
export 'commute/models/reward_badge_status.dart';
export 'commute/models/reward_ledger_entry.dart';
export 'commute/models/ride.dart';
export 'commute/models/ride_request.dart';
export 'commute/models/ride_request_status.dart';
export 'commute/models/ride_search_query.dart';
export 'commute/models/ride_search_response.dart';
export 'commute/models/ride_stop.dart';
export 'commute/models/ride_stop_input.dart';
export 'commute/models/ride_type.dart';
export 'commute/models/ride_with_stops.dart';
export 'commute/models/saved_unmatched_request.dart';
export 'commute/models/streak_reward_summary.dart';
export 'commute/models/user_role_mode.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iu7ncuww.AreaDemandSummary>,
          _isc.getType<_i8aajt3o.Campus>,
          _isc.getType<_ikas2yw6.CampusStop>,
          _isc.getType<_itbzgtf7.CommuteException>,
          _isc.getType<_iw9ouleb.DemoProfile>,
          _isc.getType<_icfctj5l.MakeMyMatchResponse>,
          _isc.getType<_irqlrtpw.MatchKind>,
          _isc.getType<_izad39fo.MatchResult>,
          _isc.getType<_igudjcg9.NearbyStopPair>,
          _isc.getType<_ien878kf.OfferRideInput>,
          _isc.getType<_i020ob4w.PlannerDayEntry>,
          _isc.getType<_ikgxpvk8.PlannerDayStatus>,
          _isc.getType<_im9914ky.RewardBadgeStatus>,
          _isc.getType<_i3clmct8.RewardLedgerEntry>,
          _isc.getType<_i2f3eg1e.Ride>,
          _isc.getType<_iuwy5vcx.RideRequest>,
          _isc.getType<_ijplbbus.RideRequestStatus>,
          _isc.getType<_idxwsvcb.RideSearchQuery>,
          _isc.getType<_irej8b4m.RideSearchResponse>,
          _isc.getType<_iccohfzk.RideStop>,
          _isc.getType<_i9eygbcy.RideStopInput>,
          _isc.getType<_i4zpyr45.RideType>,
          _isc.getType<_ixtl7syg.RideWithStops>,
          _isc.getType<_im0un4pn.SavedUnmatchedRequest>,
          _isc.getType<_i4o10e28.StreakRewardSummary>,
          _isc.getType<_iim0epvg.UserRoleMode>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iu7ncuww.AreaDemandSummary?>,
          _isc.getType<_i8aajt3o.Campus?>,
          _isc.getType<_ikas2yw6.CampusStop?>,
          _isc.getType<_itbzgtf7.CommuteException?>,
          _isc.getType<_iw9ouleb.DemoProfile?>,
          _isc.getType<_icfctj5l.MakeMyMatchResponse?>,
          _isc.getType<_irqlrtpw.MatchKind?>,
          _isc.getType<_izad39fo.MatchResult?>,
          _isc.getType<_igudjcg9.NearbyStopPair?>,
          _isc.getType<_ien878kf.OfferRideInput?>,
          _isc.getType<_i020ob4w.PlannerDayEntry?>,
          _isc.getType<_ikgxpvk8.PlannerDayStatus?>,
          _isc.getType<_im9914ky.RewardBadgeStatus?>,
          _isc.getType<_i3clmct8.RewardLedgerEntry?>,
          _isc.getType<_i2f3eg1e.Ride?>,
          _isc.getType<_iuwy5vcx.RideRequest?>,
          _isc.getType<_ijplbbus.RideRequestStatus?>,
          _isc.getType<_idxwsvcb.RideSearchQuery?>,
          _isc.getType<_irej8b4m.RideSearchResponse?>,
          _isc.getType<_iccohfzk.RideStop?>,
          _isc.getType<_i9eygbcy.RideStopInput?>,
          _isc.getType<_i4zpyr45.RideType?>,
          _isc.getType<_ixtl7syg.RideWithStops?>,
          _isc.getType<_im0un4pn.SavedUnmatchedRequest?>,
          _isc.getType<_i4o10e28.StreakRewardSummary?>,
          _isc.getType<_iim0epvg.UserRoleMode?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<_izad39fo.MatchResult>>,
          _isc.getType<List<String>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_i9eygbcy.RideStopInput>>,
          _isc.getType<List<_iccohfzk.RideStop>>,
          _isc.getType<List<_im9914ky.RewardBadgeStatus>>,
          _isc.getType<List<_i3clmct8.RewardLedgerEntry>>,
          _isc.getType<List<_ijl9iqkr.Campus>>,
          _isc.getType<List<_i3rygcik.CampusStop>>,
          _isc.getType<List<_iglji3ov.NearbyStopPair>>,
          _isc.getType<List<_ixzrooar.DemoProfile>>,
          _isc.getType<List<_ix0muwj6.RideWithStops>>,
          _isc.getType<List<_ihgsvfrf.RideRequest>>,
          _isc.getType<List<_io10kv74.PlannerDayEntry>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_imo2p6wi.SavedUnmatchedRequest>>,
          _isc.getType<List<_ibskujoq.AreaDemandSummary>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AreaDemandSummary',
          'Campus',
          'CampusStop',
          'CommuteException',
          'DemoProfile',
          'MakeMyMatchResponse',
          'MatchKind',
          'MatchResult',
          'NearbyStopPair',
          'OfferRideInput',
          'PlannerDayEntry',
          'PlannerDayStatus',
          'RewardBadgeStatus',
          'RewardLedgerEntry',
          'Ride',
          'RideRequest',
          'RideRequestStatus',
          'RideSearchQuery',
          'RideSearchResponse',
          'RideStop',
          'RideStopInput',
          'RideType',
          'RideWithStops',
          'SavedUnmatchedRequest',
          'StreakRewardSummary',
          'UserRoleMode',
          'Greeting',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iu7ncuww.AreaDemandSummary) {
      return _iu7ncuww.AreaDemandSummary.fromJson(data) as T;
    }
    if (t == _i8aajt3o.Campus) {
      return _i8aajt3o.Campus.fromJson(data) as T;
    }
    if (t == _ikas2yw6.CampusStop) {
      return _ikas2yw6.CampusStop.fromJson(data) as T;
    }
    if (t == _itbzgtf7.CommuteException) {
      return _itbzgtf7.CommuteException.fromJson(data) as T;
    }
    if (t == _iw9ouleb.DemoProfile) {
      return _iw9ouleb.DemoProfile.fromJson(data) as T;
    }
    if (t == _icfctj5l.MakeMyMatchResponse) {
      return _icfctj5l.MakeMyMatchResponse.fromJson(data) as T;
    }
    if (t == _irqlrtpw.MatchKind) {
      return _irqlrtpw.MatchKind.fromJson(data) as T;
    }
    if (t == _izad39fo.MatchResult) {
      return _izad39fo.MatchResult.fromJson(data) as T;
    }
    if (t == _igudjcg9.NearbyStopPair) {
      return _igudjcg9.NearbyStopPair.fromJson(data) as T;
    }
    if (t == _ien878kf.OfferRideInput) {
      return _ien878kf.OfferRideInput.fromJson(data) as T;
    }
    if (t == _i020ob4w.PlannerDayEntry) {
      return _i020ob4w.PlannerDayEntry.fromJson(data) as T;
    }
    if (t == _ikgxpvk8.PlannerDayStatus) {
      return _ikgxpvk8.PlannerDayStatus.fromJson(data) as T;
    }
    if (t == _im9914ky.RewardBadgeStatus) {
      return _im9914ky.RewardBadgeStatus.fromJson(data) as T;
    }
    if (t == _i3clmct8.RewardLedgerEntry) {
      return _i3clmct8.RewardLedgerEntry.fromJson(data) as T;
    }
    if (t == _i2f3eg1e.Ride) {
      return _i2f3eg1e.Ride.fromJson(data) as T;
    }
    if (t == _iuwy5vcx.RideRequest) {
      return _iuwy5vcx.RideRequest.fromJson(data) as T;
    }
    if (t == _ijplbbus.RideRequestStatus) {
      return _ijplbbus.RideRequestStatus.fromJson(data) as T;
    }
    if (t == _idxwsvcb.RideSearchQuery) {
      return _idxwsvcb.RideSearchQuery.fromJson(data) as T;
    }
    if (t == _irej8b4m.RideSearchResponse) {
      return _irej8b4m.RideSearchResponse.fromJson(data) as T;
    }
    if (t == _iccohfzk.RideStop) {
      return _iccohfzk.RideStop.fromJson(data) as T;
    }
    if (t == _i9eygbcy.RideStopInput) {
      return _i9eygbcy.RideStopInput.fromJson(data) as T;
    }
    if (t == _i4zpyr45.RideType) {
      return _i4zpyr45.RideType.fromJson(data) as T;
    }
    if (t == _ixtl7syg.RideWithStops) {
      return _ixtl7syg.RideWithStops.fromJson(data) as T;
    }
    if (t == _im0un4pn.SavedUnmatchedRequest) {
      return _im0un4pn.SavedUnmatchedRequest.fromJson(data) as T;
    }
    if (t == _i4o10e28.StreakRewardSummary) {
      return _i4o10e28.StreakRewardSummary.fromJson(data) as T;
    }
    if (t == _iim0epvg.UserRoleMode) {
      return _iim0epvg.UserRoleMode.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_iu7ncuww.AreaDemandSummary?>()) {
      return (data != null ? _iu7ncuww.AreaDemandSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8aajt3o.Campus?>()) {
      return (data != null ? _i8aajt3o.Campus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikas2yw6.CampusStop?>()) {
      return (data != null ? _ikas2yw6.CampusStop.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itbzgtf7.CommuteException?>()) {
      return (data != null ? _itbzgtf7.CommuteException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iw9ouleb.DemoProfile?>()) {
      return (data != null ? _iw9ouleb.DemoProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icfctj5l.MakeMyMatchResponse?>()) {
      return (data != null
              ? _icfctj5l.MakeMyMatchResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irqlrtpw.MatchKind?>()) {
      return (data != null ? _irqlrtpw.MatchKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izad39fo.MatchResult?>()) {
      return (data != null ? _izad39fo.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igudjcg9.NearbyStopPair?>()) {
      return (data != null ? _igudjcg9.NearbyStopPair.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ien878kf.OfferRideInput?>()) {
      return (data != null ? _ien878kf.OfferRideInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i020ob4w.PlannerDayEntry?>()) {
      return (data != null ? _i020ob4w.PlannerDayEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikgxpvk8.PlannerDayStatus?>()) {
      return (data != null ? _ikgxpvk8.PlannerDayStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im9914ky.RewardBadgeStatus?>()) {
      return (data != null ? _im9914ky.RewardBadgeStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3clmct8.RewardLedgerEntry?>()) {
      return (data != null ? _i3clmct8.RewardLedgerEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2f3eg1e.Ride?>()) {
      return (data != null ? _i2f3eg1e.Ride.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuwy5vcx.RideRequest?>()) {
      return (data != null ? _iuwy5vcx.RideRequest.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijplbbus.RideRequestStatus?>()) {
      return (data != null ? _ijplbbus.RideRequestStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idxwsvcb.RideSearchQuery?>()) {
      return (data != null ? _idxwsvcb.RideSearchQuery.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irej8b4m.RideSearchResponse?>()) {
      return (data != null ? _irej8b4m.RideSearchResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iccohfzk.RideStop?>()) {
      return (data != null ? _iccohfzk.RideStop.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9eygbcy.RideStopInput?>()) {
      return (data != null ? _i9eygbcy.RideStopInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4zpyr45.RideType?>()) {
      return (data != null ? _i4zpyr45.RideType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixtl7syg.RideWithStops?>()) {
      return (data != null ? _ixtl7syg.RideWithStops.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im0un4pn.SavedUnmatchedRequest?>()) {
      return (data != null
              ? _im0un4pn.SavedUnmatchedRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4o10e28.StreakRewardSummary?>()) {
      return (data != null
              ? _i4o10e28.StreakRewardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iim0epvg.UserRoleMode?>()) {
      return (data != null ? _iim0epvg.UserRoleMode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_izad39fo.MatchResult>) {
      return (data as List)
              .map((e) => deserialize<_izad39fo.MatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i9eygbcy.RideStopInput>) {
      return (data as List)
              .map((e) => deserialize<_i9eygbcy.RideStopInput>(e))
              .toList()
          as T;
    }
    if (t == List<_iccohfzk.RideStop>) {
      return (data as List)
              .map((e) => deserialize<_iccohfzk.RideStop>(e))
              .toList()
          as T;
    }
    if (t == List<_im9914ky.RewardBadgeStatus>) {
      return (data as List)
              .map((e) => deserialize<_im9914ky.RewardBadgeStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_i3clmct8.RewardLedgerEntry>) {
      return (data as List)
              .map((e) => deserialize<_i3clmct8.RewardLedgerEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ijl9iqkr.Campus>) {
      return (data as List)
              .map((e) => deserialize<_ijl9iqkr.Campus>(e))
              .toList()
          as T;
    }
    if (t == List<_i3rygcik.CampusStop>) {
      return (data as List)
              .map((e) => deserialize<_i3rygcik.CampusStop>(e))
              .toList()
          as T;
    }
    if (t == List<_iglji3ov.NearbyStopPair>) {
      return (data as List)
              .map((e) => deserialize<_iglji3ov.NearbyStopPair>(e))
              .toList()
          as T;
    }
    if (t == List<_ixzrooar.DemoProfile>) {
      return (data as List)
              .map((e) => deserialize<_ixzrooar.DemoProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_ix0muwj6.RideWithStops>) {
      return (data as List)
              .map((e) => deserialize<_ix0muwj6.RideWithStops>(e))
              .toList()
          as T;
    }
    if (t == List<_ihgsvfrf.RideRequest>) {
      return (data as List)
              .map((e) => deserialize<_ihgsvfrf.RideRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_io10kv74.PlannerDayEntry>) {
      return (data as List)
              .map((e) => deserialize<_io10kv74.PlannerDayEntry>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_imo2p6wi.SavedUnmatchedRequest>) {
      return (data as List)
              .map((e) => deserialize<_imo2p6wi.SavedUnmatchedRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_ibskujoq.AreaDemandSummary>) {
      return (data as List)
              .map((e) => deserialize<_ibskujoq.AreaDemandSummary>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iu7ncuww.AreaDemandSummary => 'AreaDemandSummary',
      _i8aajt3o.Campus => 'Campus',
      _ikas2yw6.CampusStop => 'CampusStop',
      _itbzgtf7.CommuteException => 'CommuteException',
      _iw9ouleb.DemoProfile => 'DemoProfile',
      _icfctj5l.MakeMyMatchResponse => 'MakeMyMatchResponse',
      _irqlrtpw.MatchKind => 'MatchKind',
      _izad39fo.MatchResult => 'MatchResult',
      _igudjcg9.NearbyStopPair => 'NearbyStopPair',
      _ien878kf.OfferRideInput => 'OfferRideInput',
      _i020ob4w.PlannerDayEntry => 'PlannerDayEntry',
      _ikgxpvk8.PlannerDayStatus => 'PlannerDayStatus',
      _im9914ky.RewardBadgeStatus => 'RewardBadgeStatus',
      _i3clmct8.RewardLedgerEntry => 'RewardLedgerEntry',
      _i2f3eg1e.Ride => 'Ride',
      _iuwy5vcx.RideRequest => 'RideRequest',
      _ijplbbus.RideRequestStatus => 'RideRequestStatus',
      _idxwsvcb.RideSearchQuery => 'RideSearchQuery',
      _irej8b4m.RideSearchResponse => 'RideSearchResponse',
      _iccohfzk.RideStop => 'RideStop',
      _i9eygbcy.RideStopInput => 'RideStopInput',
      _i4zpyr45.RideType => 'RideType',
      _ixtl7syg.RideWithStops => 'RideWithStops',
      _im0un4pn.SavedUnmatchedRequest => 'SavedUnmatchedRequest',
      _i4o10e28.StreakRewardSummary => 'StreakRewardSummary',
      _iim0epvg.UserRoleMode => 'UserRoleMode',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('findmypool.', '');
    }

    switch (data) {
      case _iu7ncuww.AreaDemandSummary():
        return 'AreaDemandSummary';
      case _i8aajt3o.Campus():
        return 'Campus';
      case _ikas2yw6.CampusStop():
        return 'CampusStop';
      case _itbzgtf7.CommuteException():
        return 'CommuteException';
      case _iw9ouleb.DemoProfile():
        return 'DemoProfile';
      case _icfctj5l.MakeMyMatchResponse():
        return 'MakeMyMatchResponse';
      case _irqlrtpw.MatchKind():
        return 'MatchKind';
      case _izad39fo.MatchResult():
        return 'MatchResult';
      case _igudjcg9.NearbyStopPair():
        return 'NearbyStopPair';
      case _ien878kf.OfferRideInput():
        return 'OfferRideInput';
      case _i020ob4w.PlannerDayEntry():
        return 'PlannerDayEntry';
      case _ikgxpvk8.PlannerDayStatus():
        return 'PlannerDayStatus';
      case _im9914ky.RewardBadgeStatus():
        return 'RewardBadgeStatus';
      case _i3clmct8.RewardLedgerEntry():
        return 'RewardLedgerEntry';
      case _i2f3eg1e.Ride():
        return 'Ride';
      case _iuwy5vcx.RideRequest():
        return 'RideRequest';
      case _ijplbbus.RideRequestStatus():
        return 'RideRequestStatus';
      case _idxwsvcb.RideSearchQuery():
        return 'RideSearchQuery';
      case _irej8b4m.RideSearchResponse():
        return 'RideSearchResponse';
      case _iccohfzk.RideStop():
        return 'RideStop';
      case _i9eygbcy.RideStopInput():
        return 'RideStopInput';
      case _i4zpyr45.RideType():
        return 'RideType';
      case _ixtl7syg.RideWithStops():
        return 'RideWithStops';
      case _im0un4pn.SavedUnmatchedRequest():
        return 'SavedUnmatchedRequest';
      case _i4o10e28.StreakRewardSummary():
        return 'StreakRewardSummary';
      case _iim0epvg.UserRoleMode():
        return 'UserRoleMode';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AreaDemandSummary') {
      return deserialize<_iu7ncuww.AreaDemandSummary>(data['data']);
    }
    if (dataClassName == 'Campus') {
      return deserialize<_i8aajt3o.Campus>(data['data']);
    }
    if (dataClassName == 'CampusStop') {
      return deserialize<_ikas2yw6.CampusStop>(data['data']);
    }
    if (dataClassName == 'CommuteException') {
      return deserialize<_itbzgtf7.CommuteException>(data['data']);
    }
    if (dataClassName == 'DemoProfile') {
      return deserialize<_iw9ouleb.DemoProfile>(data['data']);
    }
    if (dataClassName == 'MakeMyMatchResponse') {
      return deserialize<_icfctj5l.MakeMyMatchResponse>(data['data']);
    }
    if (dataClassName == 'MatchKind') {
      return deserialize<_irqlrtpw.MatchKind>(data['data']);
    }
    if (dataClassName == 'MatchResult') {
      return deserialize<_izad39fo.MatchResult>(data['data']);
    }
    if (dataClassName == 'NearbyStopPair') {
      return deserialize<_igudjcg9.NearbyStopPair>(data['data']);
    }
    if (dataClassName == 'OfferRideInput') {
      return deserialize<_ien878kf.OfferRideInput>(data['data']);
    }
    if (dataClassName == 'PlannerDayEntry') {
      return deserialize<_i020ob4w.PlannerDayEntry>(data['data']);
    }
    if (dataClassName == 'PlannerDayStatus') {
      return deserialize<_ikgxpvk8.PlannerDayStatus>(data['data']);
    }
    if (dataClassName == 'RewardBadgeStatus') {
      return deserialize<_im9914ky.RewardBadgeStatus>(data['data']);
    }
    if (dataClassName == 'RewardLedgerEntry') {
      return deserialize<_i3clmct8.RewardLedgerEntry>(data['data']);
    }
    if (dataClassName == 'Ride') {
      return deserialize<_i2f3eg1e.Ride>(data['data']);
    }
    if (dataClassName == 'RideRequest') {
      return deserialize<_iuwy5vcx.RideRequest>(data['data']);
    }
    if (dataClassName == 'RideRequestStatus') {
      return deserialize<_ijplbbus.RideRequestStatus>(data['data']);
    }
    if (dataClassName == 'RideSearchQuery') {
      return deserialize<_idxwsvcb.RideSearchQuery>(data['data']);
    }
    if (dataClassName == 'RideSearchResponse') {
      return deserialize<_irej8b4m.RideSearchResponse>(data['data']);
    }
    if (dataClassName == 'RideStop') {
      return deserialize<_iccohfzk.RideStop>(data['data']);
    }
    if (dataClassName == 'RideStopInput') {
      return deserialize<_i9eygbcy.RideStopInput>(data['data']);
    }
    if (dataClassName == 'RideType') {
      return deserialize<_i4zpyr45.RideType>(data['data']);
    }
    if (dataClassName == 'RideWithStops') {
      return deserialize<_ixtl7syg.RideWithStops>(data['data']);
    }
    if (dataClassName == 'SavedUnmatchedRequest') {
      return deserialize<_im0un4pn.SavedUnmatchedRequest>(data['data']);
    }
    if (dataClassName == 'StreakRewardSummary') {
      return deserialize<_i4o10e28.StreakRewardSummary>(data['data']);
    }
    if (dataClassName == 'UserRoleMode') {
      return deserialize<_iim0epvg.UserRoleMode>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('findmypool', this);
    _iacc.Protocol().registerHostProtocol('findmypool', this);
  }

  @override
  String getModuleName() => 'findmypool';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
