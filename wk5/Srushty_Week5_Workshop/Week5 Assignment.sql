PRAGMA foreign_keys = 0;

CREATE TABLE sqlitestudio_temp_table AS SELECT *
                                          FROM Artists;

DROP TABLE Artists;

CREATE TABLE Artists (
    artist_id    INTEGER PRIMARY KEY,
    artist_name  TEXT    NOT NULL,
    genre        TEXT    NOT NULL,
    country      TEXT    NOT NULL,
    active_since TEXT    NOT NULL
);

INSERT INTO Artists (
                        artist_id,
                        artist_name,
                        genre,
                        country,
                        active_since
                    )
                    SELECT "artist_id ",
                           artist_name,
                           "genre ",
                           "country ",
                           "active_since "
                      FROM sqlitestudio_temp_table;

CREATE TABLE sqlitestudio_temp_table0 AS SELECT *
                                           FROM Songs;

DROP TABLE Songs;

CREATE TABLE Songs (
    song_id          INTEGER PRIMARY KEY,
    title            TEXT,
    artist_id        INTEGER REFERENCES Artists (artist_id),
    album            TEXT    NOT NULL,
    release_date     TEXT    NOT NULL,
    duration_seconds INTEGER NOT NULL,
    popularity_score INTEGER NOT NULL
);

INSERT INTO Songs (
                      song_id,
                      title,
                      artist_id,
                      album,
                      release_date,
                      duration_seconds,
                      popularity_score
                  )
                  SELECT song_id,
                         title,
                         artist_id,
                         album,
                         release_date,
                         duration_seconds,
                         popularity_score
                    FROM sqlitestudio_temp_table0;

CREATE TABLE sqlitestudio_temp_table1 AS SELECT *
                                           FROM Streams;

DROP TABLE Streams;

CREATE TABLE Streams (
    [stream_id ]   INTEGER PRIMARY KEY
                           UNIQUE,
    [customer_id ] INTEGER REFERENCES Customers (customer_id) 
                           UNIQUE,
    [song_id ]             UNIQUE,
    [stream_date ] REAL    NOT NULL,
    [stream_time ] REAL    NOT NULL
);

INSERT INTO Streams (
                        [stream_id ],
                        [customer_id ],
                        [song_id ],
                        [stream_date ],
                        [stream_time ]
                    )
                    SELECT "stream_id ",
                           "customer_id ",
                           "song_id ",
                           "stream_date ",
                           "stream_time "
                      FROM sqlitestudio_temp_table1;

DROP TABLE sqlitestudio_temp_table1;

CREATE TABLE sqlitestudio_temp_table2 AS SELECT *
                                           FROM Purchases;

DROP TABLE Purchases;

CREATE TABLE Purchases (
    purchase_id   INTEGER PRIMARY KEY,
    customer_id   INTEGER REFERENCES Customers ([customer_id ]),
    song_id       INTEGER NOT NULL,
    purchase_date REAL    NOT NULL,
    price         REAL    NOT NULL
);

INSERT INTO Purchases (
                          purchase_id,
                          customer_id,
                          song_id,
                          purchase_date,
                          price
                      )
                      SELECT purchase_id,
                             customer_id,
                             song_id,
                             purchase_date,
                             price
                        FROM sqlitestudio_temp_table2;

DROP TABLE sqlitestudio_temp_table2;

DROP TABLE sqlitestudio_temp_table0;

DROP TABLE sqlitestudio_temp_table;

PRAGMA foreign_keys = 1;

PRAGMA foreign_keys = 0;

CREATE TABLE sqlitestudio_temp_table AS SELECT *
                                          FROM Customers;

DROP TABLE Customers;

CREATE TABLE Customers (
    customer_id    INTEGER PRIMARY KEY,
    first_name     TEXT    NOT NULL,
    last_name      TEXT    NOT NULL,
    email          TEXT    NOT NULL,
    join_date      REAL    NOT NULL,
    premium_member REAL    NOT NULL
);

INSERT INTO Customers (
                          customer_id,
                          first_name,
                          last_name,
                          email,
                          join_date,
                          premium_member
                      )
                      SELECT customer_id,
                             first_name,
                             last_name,
                             email,
                             join_date,
                             premium_member
                        FROM sqlitestudio_temp_table;

CREATE TABLE sqlitestudio_temp_table0 AS SELECT *
                                           FROM Purchases;

DROP TABLE Purchases;

--Basic Selection: Retrieve the titles and release dates of all songs released in 2022, ordered by release date (newest first).

SELECT title
FROM Songs
WHERE release_date >= '2022-01-01'
  AND release_date <  '2023-01-01'
ORDER BY release_date DESC

--Filtering: Find all songs with a popularity score greater than 80 and a duration less than 4 minutes (240 seconds).

SELECT *
FROM songs
WHERE popularity_score  > 80
  AND duration_seconds < 240
  
--Pattern Matching: List all artists whose names start with "The".

SELECT artist_name 
FROM Artists
WHERE artist_name ="The"

--Multiple Conditions: Find all premium customers who joined in 2022.

SELECT premium_member
FROM Customers
WHERE release_date >= "01/01/2022-12/31/2022"

--Calculations and Aliasing: Calculate the total duration (in minutes) of all songs in the database and display the result with an appropriate column name.

SELECT SUM(duration_seconds) / 60.0 AS total_duration_minutes
FROM songs

--Advanced Filtering: Find the top 5 most expensive song purchases in the database.
--Using Multiple Tables Separately: First, find all song_ids from songs with a popularity score above 90. Then, use those song_ids to find purchases of those songs.

SELECT song_id
FROM songs
WHERE popularity_score > 90;


SELECT *
FROM purchases
WHERE song_id IN (101, 205, 342);

--Range Checking: Find all purchases made between January 1, 2023 and March 31, 2023.
--Advanced Filtering with ORDER BY: Identify the songs with the highest popularity scores (above 90).

SELECT *
FROM purchases
WHERE purchase_date >= '2023-01-01'
  AND purchase_date <  '2023-04-01';