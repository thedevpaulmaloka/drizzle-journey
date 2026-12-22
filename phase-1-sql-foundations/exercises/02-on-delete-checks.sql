-- phase-1-sql-foundations/exercises/02-on-delete-checks.sql
-- Run in psql after sql/02-playlist-songs-on-delete.sql. Safe to re-run:
-- each run creates its own playlist and song.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose
SET search_path TO sandbox;

INSERT INTO playlists (name) VALUES ('Delete me') RETURNING id AS playlist_id \gset
INSERT INTO songs (title) VALUES ('Song X') RETURNING id AS song_x \gset
INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (:playlist_id, :song_x, 1);

-- RESTRICT: a song that is on a playlist can't be deleted
DELETE FROM songs WHERE id = :song_x;
-- expected: 23001 (restrict_violation), playlist_songs_song_id_fkey

-- CASCADE: deleting the playlist removes its entries
SELECT count(*) AS entries_before FROM playlist_songs WHERE playlist_id = :playlist_id;
-- expected: 1
DELETE FROM playlists WHERE id = :playlist_id;
-- expected: DELETE 1
SELECT count(*) AS entries_after FROM playlist_songs WHERE playlist_id = :playlist_id;
-- expected: 0

-- The song is now on no playlist, so RESTRICT no longer blocks it
DELETE FROM songs WHERE id = :song_x;
-- expected: DELETE 1
