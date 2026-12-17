-- phase-1-sql-foundations/sql/01-playlists.sql
-- Week 2, Day 1: keys and identity. Runs in the sandbox schema.
CREATE SCHEMA IF NOT EXISTS sandbox;
SET search_path TO sandbox;

CREATE TABLE playlists (
  id   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name text NOT NULL
);

CREATE TABLE songs (
  id    bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title text NOT NULL
);

CREATE TABLE playlist_songs (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  playlist_id bigint NOT NULL REFERENCES playlists(id),
  song_id     bigint NOT NULL REFERENCES songs(id),
  position    integer NOT NULL CHECK (position >= 1),
  added_at    timestamptz NOT NULL DEFAULT now(),
  UNIQUE (playlist_id, song_id),
  UNIQUE (playlist_id, position)
);
