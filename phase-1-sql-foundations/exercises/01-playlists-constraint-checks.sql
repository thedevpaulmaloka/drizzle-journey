-- phase-1-sql-foundations/exercises/01-playlists-constraint-checks.sql
-- Run in psql after sql/01-playlists.sql. Safe to re-run: each run creates its
-- own playlist and songs and uses their generated ids.
\set ON_ERROR_STOP 0
\set VERBOSITY verbose
SET search_path TO sandbox;

INSERT INTO playlists (name) VALUES ('Road trip') RETURNING id AS playlist_id \gset
INSERT INTO songs (title) VALUES ('Song A') RETURNING id AS song_a \gset
INSERT INTO songs (title) VALUES ('Song B') RETURNING id AS song_b \gset

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (:playlist_id, :song_a, 1);
-- ok

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (:playlist_id, :song_b, 1);
-- expected: 23505, playlist_songs_playlist_id_position_key (position taken)

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (:playlist_id, :song_a, 2);
-- expected: 23505, playlist_songs_playlist_id_song_id_key (song already on playlist)

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (:playlist_id, :song_b, 0);
-- expected: 23514, playlist_songs_position_check (position must be >= 1)
