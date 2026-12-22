-- phase-1-sql-foundations/sql/02-playlist-songs-on-delete.sql
-- Week 2, Day 3: change ON DELETE rules on the existing playlist_songs table.
-- Run ONCE, after 01-playlists.sql, on a database that already has data.
--   playlist_id: CASCADE, because an entry means nothing once its playlist is gone.
--   song_id:     RESTRICT, because removing a song must never silently change
--                users' playlists or leave gaps in their positions.
SET search_path TO sandbox;

ALTER TABLE playlist_songs
  DROP CONSTRAINT playlist_songs_playlist_id_fkey,
  ADD CONSTRAINT playlist_songs_playlist_id_fkey
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE,
  DROP CONSTRAINT playlist_songs_song_id_fkey,
  ADD CONSTRAINT playlist_songs_song_id_fkey
    FOREIGN KEY (song_id) REFERENCES songs(id) ON DELETE RESTRICT;
