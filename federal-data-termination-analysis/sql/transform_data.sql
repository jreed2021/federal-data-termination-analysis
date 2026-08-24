-- Data source: Federal Data Terminations Tracker
-- Snapshot date: August 17, 2026
-- Raw records: 375

USE federal_data_analysis;

-- ---------------------------------------------------------
-- Create cleaned analytical table
-- ---------------------------------------------------------

DROP TABLE IF EXISTS federal_data_clean;

CREATE TABLE federal_data_clean AS
SELECT
    TRIM(Section) AS section,
    TRIM(`Dataset Name`) AS dataset_name,
    NULLIF(TRIM(Acronym), '') AS acronym,
    TRIM(Description) AS description,
    NULLIF(TRIM(Caveats), '') AS caveats,
    TRIM(Agency) AS agency,
    TRIM(`Data Type`) AS data_type,
    TRIM(Status) AS status,
    NULLIF(TRIM(`Link 1 URL`), '') AS link_1_url,
    NULLIF(TRIM(`Link 1 Text`), '') AS link_1_text,
    NULLIF(TRIM(`Link 1 Source`), '') AS link_1_source,
    NULLIF(TRIM(`Link 2 URL`), '') AS link_2_url,
    NULLIF(TRIM(`Link 2 Text`), '') AS link_2_text,
    NULLIF(TRIM(`Link 2 Source`), '') AS link_2_source,
    NULLIF(TRIM(`Link 3 URL`), '') AS link_3_url,
    NULLIF(TRIM(`Link 3 Text`), '') AS link_3_text,
    NULLIF(TRIM(`Link 3 Source`), '') AS link_3_source,
    NULLIF(TRIM(`Primary Link Wayback`), '') AS primary_link_wayback
FROM federal_data_raw;


-- ---------------------------------------------------------
-- Validate cleaned table
-- ---------------------------------------------------------

SELECT COUNT(*) AS total_rows
FROM federal_data_clean;


-- ---------------------------------------------------------
-- Add derived change category
-- ---------------------------------------------------------

ALTER TABLE federal_data_clean
ADD COLUMN change_category VARCHAR(100);


-- Safe Update Mode must be disabled temporarily because
-- this update intentionally applies to every row.
SET SQL_SAFE_UPDATES = 0;

UPDATE federal_data_clean
SET change_category =
    CASE
        WHEN status = 'Dataset terminated'
            THEN 'Dataset Terminated'

        WHEN status = 'Data elements removed'
            THEN 'Data Element Removed'

        WHEN status = 'Tool taken down'
            THEN 'Tool Removed'

        WHEN status = 'Special exception: multiple tabulations discontinued'
            THEN 'Multiple Tabulations Discontinued'

        WHEN status = 'Special exception: termination proposed, not final'
            THEN 'Proposed Termination'

        WHEN status = 'Special exception: publication suspended'
            THEN 'Publication Suspended'

        WHEN status = 'Special exception: reports ended, data still available'
            THEN 'Reports Discontinued - Data Still Available'

        ELSE 'Other'
    END;

SET SQL_SAFE_UPDATES = 1;


-- ---------------------------------------------------------
-- Validate derived categories
-- ---------------------------------------------------------

SELECT
    change_category,
    COUNT(*) AS record_count
FROM federal_data_clean
GROUP BY change_category
ORDER BY record_count DESC;


-- ---------------------------------------------------------
-- Compare broad tracker section with detailed category
-- ---------------------------------------------------------

SELECT
    section,
    change_category,
    COUNT(*) AS record_count
FROM federal_data_clean
GROUP BY section, change_category
ORDER BY section, record_count DESC;