CREATE DATABASE IF NOT EXISTS chicago_crime_db;
USE chicago_crime_db;
CREATE TABLE IF NOT EXISTS crimes (
    crime_id VARCHAR(15) NOT NULL,
    case_number VARCHAR(15),

    occurred_on DATETIME NOT NULL,

    block VARCHAR(100),

    primary_type VARCHAR(100) NOT NULL,

    description VARCHAR(150) NOT NULL DEFAULT 'NOT SPECIFIED',

    location_description VARCHAR(100) NOT NULL DEFAULT 'UNKNOWN',

    arrest TINYINT(1) NOT NULL DEFAULT 0,

    domestic TINYINT(1) NOT NULL DEFAULT 0,

    beat SMALLINT,

    district SMALLINT,

    ward SMALLINT,

    community_area SMALLINT,

    fbi_code VARCHAR(5),

    year SMALLINT NOT NULL,

    updated_on DATETIME,

    latitude DECIMAL(11,8),

    longitude DECIMAL(11,8),

    severity_tier VARCHAR(20) NOT NULL,

    PRIMARY KEY (crime_id)
);
SHOW TABLES;
DESCRIBE crimes;

-- -- Total row count
SELECT COUNT(*) FROM crimes;

-- Sample records
SELECT crime_id, primary_type, severity_tier, occurred_on, arrest, district
FROM crimes
LIMIT 10;

-- Count by severity tier
SELECT severity_tier, COUNT(*) AS count
FROM crimes
GROUP BY severity_tier
ORDER BY count DESC;

-- Top 10 crime types
SELECT primary_type, COUNT(*) AS count
FROM crimes
GROUP BY primary_type
ORDER BY count DESC
LIMIT 10;

-- Arrest rate by primary type
SELECT primary_type,COUNT(*) AS total,SUM(arrest) AS arrests,
ROUND(SUM(arrest) / COUNT(*) * 100, 1) AS arrest_rate_pct
FROM crimes
GROUP BY primary_type
ORDER BY total DESC
LIMIT 10;
