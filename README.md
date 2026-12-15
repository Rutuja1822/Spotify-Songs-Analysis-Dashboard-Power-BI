# Spotify Songs Analysis Dashboard

An interactive **Spotify Songs Analysis Dashboard** built with **Power BI**, supported by **SQL analysis** and an Excel dataset. The dashboard explores song and artist statistics, genre distribution, popularity, music characteristics, and release-year trends.

## Project Overview

This project analyzes Spotify track data to understand patterns across songs, artists, genres, and audio features. The Power BI dashboard presents the analysis through KPI cards, bar charts, a donut chart, a scatter plot, and a table of top tracks.

The dashboard highlights approximately **28K songs** and **11K artists** in its headline metrics.

## Dashboard Preview

> Add the dashboard screenshot to this repository with the filename `dashboard_screenshot.webp` to display it below.

![Spotify Songs Analysis Dashboard](dashboard_screenshot.webp)

## Tools & Technologies

- **Power BI** – interactive dashboard and data visualization
- **SQL (MySQL syntax)** – aggregation, grouping, filtering, and ranking queries
- **Microsoft Excel** – source dataset

## Dataset

The supplied Excel workbook is named `spotify_songs.xlsx`. It contains a worksheet called `spotify_songs` with **32,833 rows including the header** and 27 columns.

Some of the dataset fields used in the SQL analysis include:

- `track_id`, `track_name`, `track_artist`
- `track_popularity`
- `track_album_release_date`
- `playlist_genre`
- `danceability`, `energy`, `valence`, `mode`
- `duration_ms`

## Dashboard Highlights

The dashboard includes the following views:

1. **KPI summary** – average track value shown in the dashboard, hit song rate, hit songs, total artists, total songs, and average duration.
2. **Songs by genre** – compares the number of songs across playlist genres.
3. **Songs by mode** – shows the distribution of tracks by musical mode.
4. **Average popularity by genre** – compares average track popularity across genres.
5. **Energy vs. danceability** – visualizes the relationship between the two audio features.
6. **Average valence by genre** – compares average valence across genres.
7. **Top 10 artists** – ranks artists by song count.
8. **Songs released by year** – shows the number of songs by release year.
9. **Top 10 songs** – displays tracks ranked by popularity.

## SQL Analysis

The `Project.sql` script contains queries to:

- Calculate distinct song and artist counts.
- Calculate average track popularity and average duration in minutes.
- Calculate the percentage of tracks with popularity greater than 70.
- Count songs by playlist genre.
- Compare average popularity and valence by genre.
- Count tracks by mode.
- Find the top 10 artists by number of songs.
- Retrieve the top 10 tracks by popularity.
- Count songs by album release year.
- Select track energy and danceability values for analysis.

## Repository Files

```text
Spotify-Songs-Analysis-Dashboard/
├── README.md
├── Project.sql
├── spotify_songs.xlsx
├── spotify.pbix
└── dashboard_screenshot.webp
```

## How to Explore the Project

1. Download or clone this repository.
2. Open `spotify.pbix` in **Microsoft Power BI Desktop** to explore the report.
3. Open `spotify_songs.xlsx` to review the source dataset.
4. Run `Project.sql` in a MySQL-compatible environment after loading the dataset into a table named `spotify_songs` in the `Project` database.
5. Use the dashboard filters and visual interactions to explore the report.

## Key Takeaway

The project brings together SQL-based analysis and Power BI visualizations to make Spotify song data easier to explore, compare, and interpret.

---

**Created as a data analytics portfolio project using Power BI, SQL, and Excel.**
