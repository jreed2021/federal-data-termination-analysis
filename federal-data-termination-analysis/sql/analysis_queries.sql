-- Data source: Federal Data Terminations Tracker
-- Snapshot date: August 17, 2026
-- Raw records: 375

USE federal_data_analysis;

-- =========================================================
-- FEDERAL DATA TERMINATIONS ANALYSIS
-- SQL EXPLORATORY DATA ANALYSIS
-- =========================================================


-- ---------------------------------------------------------
-- 1. Validate analytical dataset
-- ---------------------------------------------------------

SELECT COUNT(*) AS total_rows
FROM federal_data_clean;


-- ---------------------------------------------------------
-- 2. Documented changes by subject area
-- ---------------------------------------------------------

SELECT
    data_type,
    COUNT(*) AS documented_changes
FROM federal_data_clean
GROUP BY data_type
ORDER BY documented_changes DESC;


-- ---------------------------------------------------------
-- 3. Percent of tracker represented by each subject area
-- ---------------------------------------------------------

SELECT
    data_type,
    COUNT(*) AS documented_changes,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM federal_data_clean),
        1
    ) AS percent_of_tracker
FROM federal_data_clean
GROUP BY data_type
ORDER BY documented_changes DESC;


-- ---------------------------------------------------------
-- 4. Documented changes by federal agency
-- ---------------------------------------------------------

SELECT
    agency,
    COUNT(*) AS documented_changes
FROM federal_data_clean
GROUP BY agency
ORDER BY documented_changes DESC;


-- ---------------------------------------------------------
-- 5. Overall change-category distribution
-- ---------------------------------------------------------

SELECT
    change_category,
    COUNT(*) AS record_count
FROM federal_data_clean
GROUP BY change_category
ORDER BY record_count DESC;


-- ---------------------------------------------------------
-- 6. Change category by subject area
-- ---------------------------------------------------------

SELECT
    data_type,
    change_category,
    COUNT(*) AS record_count
FROM federal_data_clean
GROUP BY data_type, change_category
ORDER BY data_type, record_count DESC;


-- ---------------------------------------------------------
-- 7. Health-related records by agency
-- ---------------------------------------------------------

SELECT
    agency,
    COUNT(*) AS health_changes
FROM federal_data_clean
WHERE data_type = 'Health'
GROUP BY agency
ORDER BY health_changes DESC;


-- ---------------------------------------------------------
-- 8. Health-related change-category distribution
-- ---------------------------------------------------------

SELECT
    change_category,
    COUNT(*) AS health_records,
    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM federal_data_clean
            WHERE data_type = 'Health'
        ),
        1
    ) AS percent_of_health_records
FROM federal_data_clean
WHERE data_type = 'Health'
GROUP BY change_category
ORDER BY health_records DESC;


-- ---------------------------------------------------------
-- 9. Dataset terminations by subject area
-- ---------------------------------------------------------

SELECT
    data_type,
    COUNT(*) AS terminated_datasets
FROM federal_data_clean
WHERE change_category = 'Dataset Terminated'
GROUP BY data_type
ORDER BY terminated_datasets DESC;


-- ---------------------------------------------------------
-- 10. Dataset terminations by agency
-- ---------------------------------------------------------

SELECT
    agency,
    COUNT(*) AS terminated_datasets
FROM federal_data_clean
WHERE change_category = 'Dataset Terminated'
GROUP BY agency
ORDER BY terminated_datasets DESC;


-- ---------------------------------------------------------
-- 11. Breakdown of broad "Datasets Terminated" section
-- ---------------------------------------------------------

SELECT
    section,
    change_category,
    COUNT(*) AS record_count
FROM federal_data_clean
WHERE section = 'Datasets Terminated'
GROUP BY section, change_category
ORDER BY record_count DESC;


-- ---------------------------------------------------------
-- 12. Percentages within "Datasets Terminated" section
-- ---------------------------------------------------------

SELECT
    change_category,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM federal_data_clean
            WHERE section = 'Datasets Terminated'
        ),
        1
    ) AS percent_of_terminated_section
FROM federal_data_clean
WHERE section = 'Datasets Terminated'
GROUP BY change_category
ORDER BY record_count DESC;


-- ---------------------------------------------------------
-- 13. Top 10 agencies overall
-- ---------------------------------------------------------

SELECT
    agency,
    COUNT(*) AS documented_changes
FROM federal_data_clean
GROUP BY agency
ORDER BY documented_changes DESC
LIMIT 10;


-- ---------------------------------------------------------
-- 14. Detailed review of terminated datasets
-- ---------------------------------------------------------

SELECT
    dataset_name,
    agency,
    data_type,
    status,
    description,
    caveats
FROM federal_data_clean
WHERE change_category = 'Dataset Terminated'
ORDER BY data_type, agency, dataset_name;


-- ---------------------------------------------------------
-- 15. Detailed review of health-related changes
-- ---------------------------------------------------------

SELECT
    dataset_name,
    agency,
    change_category,
    status,
    description,
    caveats
FROM federal_data_clean
WHERE data_type = 'Health'
ORDER BY agency, dataset_name;