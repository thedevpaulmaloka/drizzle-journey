-- phase-1-sql-foundations/exercises/01-playlists-constraint-checks.sql
-- Run interactively in psql after sql/01-playlists.sql. Each bad insert must fail.
SET search_path TO sandbox;

INSERT INTO playlists (name) VALUES ('Road trip');
INSERT INTO songs (title) VALUES ('Song A'), ('Song B');

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (1, 1, 1);
-- ok

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (1, 2, 1);
-- expected: 23505, playlist_songs_playlist_id_position_key (position taken)

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (1, 1, 2);
-- expected: 23505, playlist_songs_playlist_id_song_id_key (song already on playlist)

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES (1, 2, 0);
-- expected: 23514, playlist_songs_position_check (position must be >= 1)
