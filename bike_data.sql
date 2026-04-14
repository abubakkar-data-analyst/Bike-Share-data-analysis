DROP TABLE IF EXISTS bike_share;

CREATE TABLE bike_share(
dteday DATE,
season INTEGER,
yr INTEGER,
mnth INTEGER,
hr INTEGER,
holiday INTEGER,
weekday INTEGER,
workingday INTEGER,
weathersit INTEGER,
temp NUMERIC(5,2),
atemp NUMERIC(5,2),
hum NUMERIC(5,2),
windspeed NUMERIC(5,2),
rider_type VARCHAR(50),
riders INTEGER
);

COPY bike_share
FROM 'D:\Data Analyst Projects\SQL P3 Bignner\YT_bike_share-main\YT_bike_share-main\bike_share_yr_0.csv'
DELIMITER ','
CSV HEADER;

SET datestyle = 'DMY';

select season from bike_share;

DROP TABLE IF EXISTS bike_share_2;

CREATE TABLE bike_share_2(
dteday DATE,
season INTEGER,
yr INTEGER,
mnth INTEGER,
hr INTEGER,
holiday INTEGER,
weekday INTEGER,
workingday INTEGER,
weathersit INTEGER,
temp NUMERIC(5,2),
atemp NUMERIC(5,2),
hum NUMERIC(5,2),
windspeed NUMERIC(5,2),
rider_type VARCHAR(50),
riders INTEGER
);

SET datestyle = 'DMY';

COPY bike_share_2
FROM 'D:\Data Analyst Projects\SQL P3 Bignner\YT_bike_share-main\YT_bike_share-main\bike_share_yr_1.csv'
DELIMITER ','
CSV HEADER;

DROP TABLE IF EXISTS cost_table;

CREATE TABLE cost_table(
yr INTEGER,
price NUMERIC(10,2),
COGS NUMERIC(10,2)
);

COPY cost_table
FROM 'D:\Data Analyst Projects\SQL P3 Bignner\YT_bike_share-main\YT_bike_share-main\cost_table.csv'
DELIMITER ','
CSV HEADER;


-- combine to tables with sam columns by using UNION ALL and than connect 
--third table by using WITH. and also LEFT JOIN ON()
WITH cte as(
select * from bike_share
union all
select * from bike_share_2)

select  
dteday,
season,
a.yr,
weekday,
hr,
rider_type,
riders,
price,
COGS,
riders*price as revenue,
riders*price-COGS as profit

From cte a
LEFT JOIN cost_table b
ON a.yr = b.yr


