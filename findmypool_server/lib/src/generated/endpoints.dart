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
import 'package:findmypool_server/src/generated/commute/models/offer_ride_input.dart'
    as _izb3gppq;
import 'package:findmypool_server/src/generated/commute/models/ride_search_query.dart'
    as _ij3otlvm;
import 'package:findmypool_server/src/generated/commute/models/ride_type.dart'
    as _iylmsful;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../commute/endpoints/commute_endpoint.dart' as _ivpiugps;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'commute': _ivpiugps.CommuteEndpoint()
        ..initialize(
          server,
          'commute',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['commute'] = _is.EndpointConnector(
      name: 'commute',
      endpoint: endpoints['commute']!,
      methodConnectors: {
        'ensureDemoSeeded': _is.MethodConnector(
          name: 'ensureDemoSeeded',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .ensureDemoSeeded(session),
        ),
        'getCampuses': _is.MethodConnector(
          name: 'getCampuses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getCampuses(session),
        ),
        'getCampusStops': _is.MethodConnector(
          name: 'getCampusStops',
          params: {
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getCampusStops(
                    session,
                    params['campusId'],
                  ),
        ),
        'getNearbyStopPairs': _is.MethodConnector(
          name: 'getNearbyStopPairs',
          params: {
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getNearbyStopPairs(
                    session,
                    params['campusId'],
                  ),
        ),
        'getDemoProfiles': _is.MethodConnector(
          name: 'getDemoProfiles',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getDemoProfiles(session),
        ),
        'offerRide': _is.MethodConnector(
          name: 'offerRide',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<_izb3gppq.OfferRideInput>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['commute'] as _ivpiugps.CommuteEndpoint).offerRide(
                    session,
                    params['input'],
                  ),
        ),
        'getRidesForDriver': _is.MethodConnector(
          name: 'getRidesForDriver',
          params: {
            'driverProfileId': _is.ParameterDescription(
              name: 'driverProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getRidesForDriver(
                    session,
                    params['driverProfileId'],
                  ),
        ),
        'getRidesForCampus': _is.MethodConnector(
          name: 'getRidesForCampus',
          params: {
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getRidesForCampus(
                    session,
                    params['campusId'],
                  ),
        ),
        'findRides': _is.MethodConnector(
          name: 'findRides',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_ij3otlvm.RideSearchQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['commute'] as _ivpiugps.CommuteEndpoint).findRides(
                    session,
                    params['query'],
                  ),
        ),
        'makeMyMatch': _is.MethodConnector(
          name: 'makeMyMatch',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_ij3otlvm.RideSearchQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .makeMyMatch(
                    session,
                    params['query'],
                  ),
        ),
        'createRideRequest': _is.MethodConnector(
          name: 'createRideRequest',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'riderProfileId': _is.ParameterDescription(
              name: 'riderProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupStop': _is.ParameterDescription(
              name: 'pickupStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropStop': _is.ParameterDescription(
              name: 'dropStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'travelDay': _is.ParameterDescription(
              name: 'travelDay',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isAlternative': _is.ParameterDescription(
              name: 'isAlternative',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'alternativeNote': _is.ParameterDescription(
              name: 'alternativeNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .createRideRequest(
                    session,
                    rideId: params['rideId'],
                    riderProfileId: params['riderProfileId'],
                    pickupStop: params['pickupStop'],
                    dropStop: params['dropStop'],
                    travelDay: params['travelDay'],
                    isAlternative: params['isAlternative'],
                    alternativeNote: params['alternativeNote'],
                  ),
        ),
        'getRiderRequests': _is.MethodConnector(
          name: 'getRiderRequests',
          params: {
            'riderProfileId': _is.ParameterDescription(
              name: 'riderProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getRiderRequests(
                    session,
                    params['riderProfileId'],
                  ),
        ),
        'getDriverIncomingRequests': _is.MethodConnector(
          name: 'getDriverIncomingRequests',
          params: {
            'driverProfileId': _is.ParameterDescription(
              name: 'driverProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getDriverIncomingRequests(
                    session,
                    params['driverProfileId'],
                  ),
        ),
        'respondToRideRequest': _is.MethodConnector(
          name: 'respondToRideRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverProfileId': _is.ParameterDescription(
              name: 'driverProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .respondToRideRequest(
                    session,
                    requestId: params['requestId'],
                    driverProfileId: params['driverProfileId'],
                    accept: params['accept'],
                  ),
        ),
        'markRideCompleted': _is.MethodConnector(
          name: 'markRideCompleted',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .markRideCompleted(
                    session,
                    requestId: params['requestId'],
                    profileId: params['profileId'],
                  ),
        ),
        'getWeeklyPlanner': _is.MethodConnector(
          name: 'getWeeklyPlanner',
          params: {
            'riderProfileId': _is.ParameterDescription(
              name: 'riderProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupStop': _is.ParameterDescription(
              name: 'pickupStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropStop': _is.ParameterDescription(
              name: 'dropStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredStartMinutes': _is.ParameterDescription(
              name: 'preferredStartMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'preferredEndMinutes': _is.ParameterDescription(
              name: 'preferredEndMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rideType': _is.ParameterDescription(
              name: 'rideType',
              type: _is.getType<_iylmsful.RideType>(),
              nullable: false,
            ),
            'selectedDays': _is.ParameterDescription(
              name: 'selectedDays',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getWeeklyPlanner(
                    session,
                    riderProfileId: params['riderProfileId'],
                    campusId: params['campusId'],
                    pickupStop: params['pickupStop'],
                    dropStop: params['dropStop'],
                    preferredStartMinutes: params['preferredStartMinutes'],
                    preferredEndMinutes: params['preferredEndMinutes'],
                    rideType: params['rideType'],
                    selectedDays: params['selectedDays'],
                  ),
        ),
        'saveUnmatchedRequest': _is.MethodConnector(
          name: 'saveUnmatchedRequest',
          params: {
            'riderProfileId': _is.ParameterDescription(
              name: 'riderProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupArea': _is.ParameterDescription(
              name: 'pickupArea',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropStop': _is.ParameterDescription(
              name: 'dropStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredStartMinutes': _is.ParameterDescription(
              name: 'preferredStartMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'preferredEndMinutes': _is.ParameterDescription(
              name: 'preferredEndMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rideType': _is.ParameterDescription(
              name: 'rideType',
              type: _is.getType<_iylmsful.RideType>(),
              nullable: false,
            ),
            'travelDays': _is.ParameterDescription(
              name: 'travelDays',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .saveUnmatchedRequest(
                    session,
                    riderProfileId: params['riderProfileId'],
                    campusId: params['campusId'],
                    pickupArea: params['pickupArea'],
                    dropStop: params['dropStop'],
                    preferredStartMinutes: params['preferredStartMinutes'],
                    preferredEndMinutes: params['preferredEndMinutes'],
                    rideType: params['rideType'],
                    travelDays: params['travelDays'],
                  ),
        ),
        'getSavedRequestsForRider': _is.MethodConnector(
          name: 'getSavedRequestsForRider',
          params: {
            'riderProfileId': _is.ParameterDescription(
              name: 'riderProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getSavedRequestsForRider(
                    session,
                    params['riderProfileId'],
                  ),
        ),
        'getAreaDemandSummary': _is.MethodConnector(
          name: 'getAreaDemandSummary',
          params: {
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getAreaDemandSummary(
                    session,
                    params['campusId'],
                  ),
        ),
        'getStreakAndRewards': _is.MethodConnector(
          name: 'getStreakAndRewards',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _ivpiugps.CommuteEndpoint)
                  .getStreakAndRewards(
                    session,
                    params['profileId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
