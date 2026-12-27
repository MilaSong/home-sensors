-- Creates the tables for the sensor data.
-- Safe to run again: existing tables and readings are kept.
--

-- Settings -------------------------------------------------------------------

\set firstboard_room 'living_room'

-- Setup ----------------------------------------------------------------------

\set ON_ERROR_STOP on
SET client_min_messages = warning;

CREATE EXTENSION IF NOT EXISTS timescaledb;
BEGIN;

CREATE TABLE IF NOT EXISTS boards (
  name TEXT PRIMARY KEY,
  room TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS readings (
  time   TIMESTAMPTZ NOT NULL DEFAULT now(),
  board  TEXT NOT NULL REFERENCES boards (name),
  metric TEXT NOT NULL,
  value  DOUBLE PRECISION NOT NULL
) WITH (
  tsdb.hypertable,
  tsdb.segmentby = 'board, metric',
  tsdb.orderby = 'time DESC'
);

CREATE INDEX IF NOT EXISTS readings_board_metric_time_idx
  ON readings (board, metric, time DESC);

INSERT INTO boards (name, room) VALUES
  ('firstboard', :'firstboard_room')
ON CONFLICT (name) DO UPDATE SET room = EXCLUDED.room;

COMMIT;

\echo 'Database is ready. Boards:'
SELECT name, room FROM boards ORDER BY name;