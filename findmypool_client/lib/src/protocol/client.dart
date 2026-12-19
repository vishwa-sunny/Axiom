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
import 'package:findmypool_client/src/protocol/commute/models/area_demand_summary.dart'
    as _ibskujoq;
import 'package:findmypool_client/src/protocol/commute/models/campus.dart'
    as _ijl9iqkr;
import 'package:findmypool_client/src/protocol/commute/models/campus_stop.dart'
    as _i3rygcik;
import 'package:findmypool_client/src/protocol/commute/models/demo_profile.dart'
    as _ixzrooar;
import 'package:findmypool_client/src/protocol/commute/models/make_my_match_response.dart'
    as _ic2ugkf6;
import 'package:findmypool_client/src/protocol/commute/models/nearby_stop_pair.dart'
    as _iglji3ov;
import 'package:findmypool_client/src/protocol/commute/models/offer_ride_input.dart'
    as _irfo7jeq;
import 'package:findmypool_client/src/protocol/commute/models/planner_day_entry.dart'
    as _io10kv74;
import 'package:findmypool_client/src/protocol/commute/models/ride_request.dart'
    as _ihgsvfrf;
import 'package:findmypool_client/src/protocol/commute/models/ride_search_query.dart'
    as _i80eevn9;
import 'package:findmypool_client/src/protocol/commute/models/ride_search_response.dart'
    as _ievbst81;
import 'package:findmypool_client/src/protocol/commute/models/ride_type.dart'
    as _ipt66itt;
import 'package:findmypool_client/src/protocol/commute/models/ride_with_stops.dart'
    as _ix0muwj6;
import 'package:findmypool_client/src/protocol/commute/models/saved_unmatched_request.dart'
    as _imo2p6wi;
import 'package:findmypool_client/src/protocol/commute/models/streak_reward_summary.dart'
    as _itpx2plk;
import 'package:findmypool_client/src/protocol/greetings/greeting.dart'
    as _iue6bpmh;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Main Serverpod RPC endpoint for Commute IQ.
///
/// Owner: Meghana (Serverpod backend models, endpoints, database, request flow).
/// Uses [RideMatchingEngine] (owned by Rithika) for deterministic matching,
/// Make My Match alternatives, and streak/reward calculations.
/// {@category Endpoint}
class EndpointCommute extends _isc.EndpointRef {
  EndpointCommute(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'commute';

  /// Idempotently seeds demo campuses, stops, profiles, rides, requests, and
  /// reward examples. Safe to call on every app start.
  _ida.Future<void> ensureDemoSeeded() => caller.callServerEndpoint<void>(
    'commute',
    'ensureDemoSeeded',
    {},
  );

  /// Returns all sample campuses.
  _ida.Future<List<_ijl9iqkr.Campus>> getCampuses() =>
      caller.callServerEndpoint<List<_ijl9iqkr.Campus>>(
        'commute',
        'getCampuses',
        {},
      );

  /// Returns predefined sample stops for a campus, ordered along the corridor.
  _ida.Future<List<_i3rygcik.CampusStop>> getCampusStops(int campusId) =>
      caller.callServerEndpoint<List<_i3rygcik.CampusStop>>(
        'commute',
        'getCampusStops',
        {'campusId': campusId},
      );

  /// Returns predefined nearby sample stop pairs for a campus.
  _ida.Future<List<_iglji3ov.NearbyStopPair>> getNearbyStopPairs(
    int campusId,
  ) => caller.callServerEndpoint<List<_iglji3ov.NearbyStopPair>>(
    'commute',
    'getNearbyStopPairs',
    {'campusId': campusId},
  );

  /// Returns all available demo profiles (clearly marked as demo).
  _ida.Future<List<_ixzrooar.DemoProfile>> getDemoProfiles() =>
      caller.callServerEndpoint<List<_ixzrooar.DemoProfile>>(
        'commute',
        'getDemoProfiles',
        {},
      );

  /// Validates and saves a new ride offered by a driver.
  _ida.Future<_ix0muwj6.RideWithStops> offerRide(
    _irfo7jeq.OfferRideInput input,
  ) => caller.callServerEndpoint<_ix0muwj6.RideWithStops>(
    'commute',
    'offerRide',
    {'input': input},
  );

  /// Lists all rides offered by a driver profile with per-day seat availability.
  _ida.Future<List<_ix0muwj6.RideWithStops>> getRidesForDriver(
    int driverProfileId,
  ) => caller.callServerEndpoint<List<_ix0muwj6.RideWithStops>>(
    'commute',
    'getRidesForDriver',
    {'driverProfileId': driverProfileId},
  );

  /// Lists all active rides for a given campus with per-day seat availability.
  _ida.Future<List<_ix0muwj6.RideWithStops>> getRidesForCampus(int campusId) =>
      caller.callServerEndpoint<List<_ix0muwj6.RideWithStops>>(
        'commute',
        'getRidesForCampus',
        {'campusId': campusId},
      );

  /// Searches for exact ride matches using deterministic backend rules.
  /// Also reports how many alternatives "Make My Match" can explore.
  _ida.Future<_ievbst81.RideSearchResponse> findRides(
    _i80eevn9.RideSearchQuery query,
  ) => caller.callServerEndpoint<_ievbst81.RideSearchResponse>(
    'commute',
    'findRides',
    {'query': query},
  );

  /// Signature "Make My Match" endpoint: returns alternative rides outside the
  /// rider's exact time window (±15 min default) or via predefined nearby
  /// sample stops, with truthful adjustment notes.
  _ida.Future<_ic2ugkf6.MakeMyMatchResponse> makeMyMatch(
    _i80eevn9.RideSearchQuery query,
  ) => caller.callServerEndpoint<_ic2ugkf6.MakeMyMatchResponse>(
    'commute',
    'makeMyMatch',
    {'query': query},
  );

  /// Creates a `pending` ride request for a specific ride and travel day.
  _ida.Future<_ihgsvfrf.RideRequest> createRideRequest({
    required int rideId,
    required int riderProfileId,
    required String pickupStop,
    required String dropStop,
    required String travelDay,
    required bool isAlternative,
    String? alternativeNote,
  }) => caller.callServerEndpoint<_ihgsvfrf.RideRequest>(
    'commute',
    'createRideRequest',
    {
      'rideId': rideId,
      'riderProfileId': riderProfileId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'travelDay': travelDay,
      'isAlternative': isAlternative,
      'alternativeNote': alternativeNote,
    },
  );

  /// Returns all ride requests sent by a rider profile.
  _ida.Future<List<_ihgsvfrf.RideRequest>> getRiderRequests(
    int riderProfileId,
  ) => caller.callServerEndpoint<List<_ihgsvfrf.RideRequest>>(
    'commute',
    'getRiderRequests',
    {'riderProfileId': riderProfileId},
  );

  /// Returns all incoming/active ride requests for a driver profile.
  _ida.Future<List<_ihgsvfrf.RideRequest>> getDriverIncomingRequests(
    int driverProfileId,
  ) => caller.callServerEndpoint<List<_ihgsvfrf.RideRequest>>(
    'commute',
    'getDriverIncomingRequests',
    {'driverProfileId': driverProfileId},
  );

  /// Driver accepts or declines a `pending` ride request.
  ///
  /// Uses a database transaction with `LockMode.forUpdate` on the parent [Ride]
  /// row to protect against simultaneous seat overbooking on PostgreSQL.
  _ida.Future<_ihgsvfrf.RideRequest> respondToRideRequest({
    required int requestId,
    required int driverProfileId,
    required bool accept,
  }) => caller.callServerEndpoint<_ihgsvfrf.RideRequest>(
    'commute',
    'respondToRideRequest',
    {
      'requestId': requestId,
      'driverProfileId': driverProfileId,
      'accept': accept,
    },
  );

  /// Demo completion action.
  ///
  /// Both driver AND rider must mark a `confirmed` ride complete before it:
  /// 1. Transitions to `completed`.
  /// 2. Counts toward Commute Streaks.
  /// 3. Awards 10 Commute Points per participant (guarded against duplicates
  ///    both in transaction logic and by unique index `(profileId, rideRequestId)`).
  _ida.Future<_ihgsvfrf.RideRequest> markRideCompleted({
    required int requestId,
    required int profileId,
  }) => caller.callServerEndpoint<_ihgsvfrf.RideRequest>(
    'commute',
    'markRideCompleted',
    {
      'requestId': requestId,
      'profileId': profileId,
    },
  );

  /// Builds the live weekly commute planner from actual persisted requests
  /// and live backend matching results.
  _ida.Future<List<_io10kv74.PlannerDayEntry>> getWeeklyPlanner({
    required int riderProfileId,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ipt66itt.RideType rideType,
    required List<String> selectedDays,
  }) => caller.callServerEndpoint<List<_io10kv74.PlannerDayEntry>>(
    'commute',
    'getWeeklyPlanner',
    {
      'riderProfileId': riderProfileId,
      'campusId': campusId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType,
      'selectedDays': selectedDays,
    },
  );

  /// Saves an unmatched ride request (general pickup area only, never exact home address).
  _ida.Future<_imo2p6wi.SavedUnmatchedRequest> saveUnmatchedRequest({
    required int riderProfileId,
    required int campusId,
    required String pickupArea,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required _ipt66itt.RideType rideType,
    required List<String> travelDays,
  }) => caller.callServerEndpoint<_imo2p6wi.SavedUnmatchedRequest>(
    'commute',
    'saveUnmatchedRequest',
    {
      'riderProfileId': riderProfileId,
      'campusId': campusId,
      'pickupArea': pickupArea,
      'dropStop': dropStop,
      'preferredStartMinutes': preferredStartMinutes,
      'preferredEndMinutes': preferredEndMinutes,
      'rideType': rideType,
      'travelDays': travelDays,
    },
  );

  /// Returns saved unmatched requests owned by a rider.
  _ida.Future<List<_imo2p6wi.SavedUnmatchedRequest>> getSavedRequestsForRider(
    int riderProfileId,
  ) => caller.callServerEndpoint<List<_imo2p6wi.SavedUnmatchedRequest>>(
    'commute',
    'getSavedRequestsForRider',
    {'riderProfileId': riderProfileId},
  );

  /// Aggregate, privacy-friendly area-level demand summary for drivers.
  /// Never exposes exact home addresses, names, or personal identifiers.
  _ida.Future<List<_ibskujoq.AreaDemandSummary>> getAreaDemandSummary(
    int campusId,
  ) => caller.callServerEndpoint<List<_ibskujoq.AreaDemandSummary>>(
    'commute',
    'getAreaDemandSummary',
    {'campusId': campusId},
  );

  /// Computes live Commute Streak, Commute Points, and badge status for a profile.
  _ida.Future<_itpx2plk.StreakRewardSummary> getStreakAndRewards(
    int profileId,
  ) => caller.callServerEndpoint<_itpx2plk.StreakRewardSummary>(
    'commute',
    'getStreakAndRewards',
    {'profileId': profileId},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iue6bpmh.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iue6bpmh.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointCommute commute = EndpointCommute(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'commute': commute,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
