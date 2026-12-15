create database Project;
use Project;
select * from spotify_songs;

SELECT
    COUNT(DISTINCT track_id) AS total_songs,
    COUNT(DISTINCT track_artist) AS total_artists,
    ROUND(AVG(track_popularity), 2) AS avg_popularity,
    ROUND(AVG(duration_ms) / 60000.0, 2) AS avg_duration_minutes,
    ROUND(SUM(CASE WHEN track_popularity > 70 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS hit_rate_percentage
FROM spotify_songs;

SELECT playlist_genre, COUNT(*) AS total_songs
FROM spotify_songs
GROUP BY playlist_genre
ORDER BY total_songs DESC;

SELECT playlist_genre, ROUND(AVG(track_popularity), 2) AS avg_popularity
FROM spotify_songs
GROUP BY playlist_genre
ORDER BY avg_popularity DESC;

SELECT
    CASE
        WHEN mode = 1 THEN 'Major'
        WHEN mode = 0 THEN 'Minor'
        ELSE 'Unknown'
    END AS mode_type,
    COUNT(*) AS total_songs
FROM spotify_songs
GROUP BY mode;

SELECT playlist_genre, ROUND(AVG(valence), 3) AS avg_valence
FROM spotify_songs
GROUP BY playlist_genre
ORDER BY avg_valence DESC;

SELECT track_artist, COUNT(*) AS song_count
FROM spotify_songs
GROUP BY track_artist
ORDER BY song_count DESC
LIMIT 10;

SELECT track_name, track_artist, track_popularity
FROM spotify_songs
ORDER BY track_popularity DESC
LIMIT 10;

SELECT YEAR(track_album_release_date) AS release_year, COUNT(*) AS songs_released
FROM spotify_songs
WHERE track_album_release_date IS NOT NULL
GROUP BY YEAR(track_album_release_date)
ORDER BY release_year ASC;

SELECT RIGHT(track_album_release_date, 4) AS release_year, COUNT(*) AS songs_released
FROM spotify_songs
GROUP BY RIGHT(track_album_release_date, 4)
ORDER BY release_year ASC;

SELECT playlist_genre, energy, danceability, track_name
FROM spotify_songs
WHERE energy IS NOT NULL AND danceability IS NOT NULL;


