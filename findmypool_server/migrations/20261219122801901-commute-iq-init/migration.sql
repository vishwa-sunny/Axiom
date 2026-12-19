BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "city" text NOT NULL,
    "isDemo" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "campus__code__unique_idx" ON "campus" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_stop" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "stopName" text NOT NULL,
    "areaGroup" text NOT NULL,
    "sortOrder" bigint NOT NULL,
    "isDemo" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "campus_stop_unique_idx" ON "campus_stop" USING btree ("campusId", "stopName");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "demo_profile" (
    "id" bigserial PRIMARY KEY,
    "demoKey" text NOT NULL,
    "displayName" text NOT NULL,
    "roleMode" text NOT NULL,
    "campusId" bigint NOT NULL,
    "campusName" text NOT NULL,
    "departmentLabel" text NOT NULL,
    "vehiclePreference" text,
    "avatarInitials" text NOT NULL,
    "accentHex" text NOT NULL,
    "bioNote" text NOT NULL,
    "isDemo" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "demo_profile__demoKey__unique_idx" ON "demo_profile" USING btree ("demoKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "nearby_stop_pair" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "stopName" text NOT NULL,
    "nearbyStopName" text NOT NULL,
    "note" text NOT NULL,
    "isDemo" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "nearby_stop_pair_unique_idx" ON "nearby_stop_pair" USING btree ("campusId", "stopName", "nearbyStopName");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "reward_ledger_entry" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint NOT NULL,
    "rideRequestId" bigint NOT NULL,
    "points" bigint NOT NULL,
    "tripDate" text NOT NULL,
    "reason" text NOT NULL,
    "awardedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "reward_ledger_unique_award_idx" ON "reward_ledger_entry" USING btree ("profileId", "rideRequestId");
CREATE INDEX "reward_ledger_profile_idx" ON "reward_ledger_entry" USING btree ("profileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride" (
    "id" bigserial PRIMARY KEY,
    "rideKey" text NOT NULL,
    "driverProfileId" bigint NOT NULL,
    "campusId" bigint NOT NULL,
    "driverName" text NOT NULL,
    "campusName" text NOT NULL,
    "rideType" text NOT NULL,
    "totalSeats" bigint NOT NULL,
    "recurringDays" json NOT NULL,
    "notes" text,
    "isDemo" boolean NOT NULL DEFAULT true,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride__rideKey__unique_idx" ON "ride" USING btree ("rideKey");
CREATE INDEX "ride_campus_active_idx" ON "ride" USING btree ("campusId", "isActive");
CREATE INDEX "ride_driver_idx" ON "ride" USING btree ("driverProfileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_request" (
    "id" bigserial PRIMARY KEY,
    "requestKey" text NOT NULL,
    "rideId" bigint NOT NULL,
    "riderProfileId" bigint NOT NULL,
    "driverProfileId" bigint NOT NULL,
    "riderName" text NOT NULL,
    "driverName" text NOT NULL,
    "campusId" bigint NOT NULL,
    "pickupStop" text NOT NULL,
    "dropStop" text NOT NULL,
    "pickupMinutes" bigint NOT NULL,
    "travelDay" text NOT NULL,
    "tripDate" text NOT NULL,
    "rideType" text NOT NULL,
    "status" text NOT NULL,
    "isAlternative" boolean NOT NULL DEFAULT false,
    "alternativeNote" text,
    "driverMarkedComplete" boolean NOT NULL DEFAULT false,
    "riderMarkedComplete" boolean NOT NULL DEFAULT false,
    "completedAt" timestamp without time zone,
    "pointsAwarded" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_request__requestKey__unique_idx" ON "ride_request" USING btree ("requestKey");
CREATE INDEX "ride_request_ride_day_status_idx" ON "ride_request" USING btree ("rideId", "travelDay", "status");
CREATE INDEX "ride_request_rider_status_idx" ON "ride_request" USING btree ("riderProfileId", "status");
CREATE INDEX "ride_request_driver_status_idx" ON "ride_request" USING btree ("driverProfileId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_stop" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "stopName" text NOT NULL,
    "stopOrder" bigint NOT NULL,
    "pickupMinutes" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "ride_stop_order_unique_idx" ON "ride_stop" USING btree ("rideId", "stopOrder");
CREATE INDEX "ride_stop_name_idx" ON "ride_stop" USING btree ("rideId", "stopName");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "saved_unmatched_request" (
    "id" bigserial PRIMARY KEY,
    "requestKey" text NOT NULL,
    "riderProfileId" bigint NOT NULL,
    "riderName" text NOT NULL,
    "campusId" bigint NOT NULL,
    "campusName" text NOT NULL,
    "pickupArea" text NOT NULL,
    "dropStop" text NOT NULL,
    "preferredStartMinutes" bigint NOT NULL,
    "preferredEndMinutes" bigint NOT NULL,
    "rideType" text NOT NULL,
    "travelDays" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "saved_unmatched_request__requestKey__unique_idx" ON "saved_unmatched_request" USING btree ("requestKey");
CREATE INDEX "saved_unmatched_campus_idx" ON "saved_unmatched_request" USING btree ("campusId");
CREATE INDEX "saved_unmatched_rider_idx" ON "saved_unmatched_request" USING btree ("riderProfileId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_stop"
    ADD CONSTRAINT "campus_stop_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "demo_profile"
    ADD CONSTRAINT "demo_profile_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "nearby_stop_pair"
    ADD CONSTRAINT "nearby_stop_pair_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reward_ledger_entry"
    ADD CONSTRAINT "reward_ledger_entry_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "demo_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reward_ledger_entry"
    ADD CONSTRAINT "reward_ledger_entry_fk_1"
    FOREIGN KEY("rideRequestId")
    REFERENCES "ride_request"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_0"
    FOREIGN KEY("driverProfileId")
    REFERENCES "demo_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_1"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_1"
    FOREIGN KEY("riderProfileId")
    REFERENCES "demo_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_2"
    FOREIGN KEY("driverProfileId")
    REFERENCES "demo_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_3"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_stop"
    ADD CONSTRAINT "ride_stop_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "saved_unmatched_request"
    ADD CONSTRAINT "saved_unmatched_request_fk_0"
    FOREIGN KEY("riderProfileId")
    REFERENCES "demo_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "saved_unmatched_request"
    ADD CONSTRAINT "saved_unmatched_request_fk_1"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR findmypool
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('findmypool', '20261219122801901-commute-iq-init', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122801901-commute-iq-init', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
