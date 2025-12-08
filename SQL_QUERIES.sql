-- STEP 1: Create the Project Database
CREATE DATABASE hospital_performance_db;

-- Select the database for all operations
USE hospital_performance_db;
#####2
-- STEP 2: Create the Staging Table
USE hospital_performance_db;

drop TABLE staging_hospital_data ;

CREATE TABLE staging_hospital_data (
    hospital_id VARCHAR(6),
    hospital_name VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    state CHAR(2),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    zip_code VARCHAR(10),
    county VARCHAR(100),
    telephone_number VARCHAR(20),
    hospital_type VARCHAR(100),
    hospital_ownership VARCHAR(100),
    emergency_services VARCHAR(10),
    meets_criteria_for_birthing_friendly_designation VARCHAR(10),
    hospital_overall_rating VARCHAR(10),
    hospital_overall_rating_footnote VARCHAR(10),
    mort_group_measure_count INT,
    count_of_facility_mort_measures INT,
    count_of_mort_measures_better INT,
    count_of_mort_measures_no_different INT,
    count_of_mort_measures_worse INT,
    mort_group_footnote VARCHAR(10),
    safety_group_measure_count INT,
    count_of_facility_safety_measures INT,
    count_of_safety_measures_better INT,
    count_of_safety_measures_no_different INT,
    count_of_safety_measures_worse INT,
    safety_group_footnote VARCHAR(10),
    readm_group_measure_count INT,
    count_of_facility_readm_measures INT,
    count_of_readm_measures_better INT,
    count_of_readm_measures_no_different INT,
    count_of_readm_measures_worse INT,
    readm_group_footnote VARCHAR(10),
    pt_exp_group_measure_count INT,
    count_of_facility_pt_exp_measures INT,
    pt_exp_group_footnote VARCHAR(10),
    te_group_measure_count INT,
    count_of_facility_te_measures INT,
    te_group_footnote VARCHAR(10),
    measure_name VARCHAR(255),
    measure_id VARCHAR(50),
    compared_to_national VARCHAR(100),
    denominator INT,
    score DECIMAL(6,2),
    lower_estimate DECIMAL(6,2),
    higher_estimate DECIMAL(6,2),
    measure_start_date DATE,
    measure_end_date DATE,
    number_of_discharges INT,
    excess_readmission_ratio DECIMAL(6,4),
    predicted_readmission_rate DECIMAL(6,2),
    expected_readmission_rate DECIMAL(6,2),
    number_of_readmissions INT,
    start_date DATE,
    end_date DATE
);




--
SHOW VARIABLES LIKE 'secure_file_priv';
-- Import CSV   (put the file into folder from result above)
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 9.4/Uploads/hospital_master_finalV20251207.csv'
INTO TABLE staging_hospital_data
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
  @hospital_id,
  @hospital_name,
  @address,
  @city,
  @state,
  @zip_code,
  @latitude,
  @longitude,
  @county,
  @telephone_number,
  @hospital_type,
  @hospital_ownership,
  @emergency_services,
  @meets_criteria_for_birthing_friendly_designation,
  @hospital_overall_rating,
  @hospital_overall_rating_footnote,
  @mort_group_measure_count,
  @count_of_facility_mort_measures,
  @count_of_mort_measures_better,
  @count_of_mort_measures_no_different,
  @count_of_mort_measures_worse,
  @mort_group_footnote,
  @safety_group_measure_count,
  @count_of_facility_safety_measures,
  @count_of_safety_measures_better,
  @count_of_safety_measures_no_different,
  @count_of_safety_measures_worse,
  @safety_group_footnote,
  @readm_group_measure_count,
  @count_of_facility_readm_measures,
  @count_of_readm_measures_better,
  @count_of_readm_measures_no_different,
  @count_of_readm_measures_worse,
  @readm_group_footnote,
  @pt_exp_group_measure_count,
  @count_of_facility_pt_exp_measures,
  @pt_exp_group_footnote,
  @te_group_measure_count,
  @count_of_facility_te_measures,
  @te_group_footnote,
  @measure_name,
  @measure_id,
  @compared_to_national,
  @denominator,
  @score,
  @lower_estimate,
  @higher_estimate,
  @measure_start_date,
  @measure_end_date,
  @number_of_discharges,
  @excess_readmission_ratio,
  @predicted_readmission_rate,
  @expected_readmission_rate,
  @number_of_readmissions,
  @start_date,
  @end_date
)
SET hospital_id = NULLIF(NULLIF(TRIM(@hospital_id),''),'NULL'),
    hospital_name = NULLIF(NULLIF(TRIM(@hospital_name),''),'NULL'),
    address = NULLIF(NULLIF(TRIM(@address),''),'NULL'),
    city = NULLIF(NULLIF(TRIM(@city),''),'NULL'),
    state = NULLIF(NULLIF(TRIM(@state),''),'NULL'),
    zip_code = NULLIF(NULLIF(TRIM(@zip_code),''),'NULL'),
    latitude = NULLIF(NULLIF(TRIM(@latitude),''),'NULL'),
    longitude = NULLIF(NULLIF(TRIM(@longitude),''),'NULL'),
    county = NULLIF(NULLIF(TRIM(@county),''),'NULL'),
    telephone_number = NULLIF(NULLIF(TRIM(@telephone_number),''),'NULL'),
    hospital_type = NULLIF(NULLIF(TRIM(@hospital_type),''),'NULL'),
    hospital_ownership = NULLIF(NULLIF(TRIM(@hospital_ownership),''),'NULL'),
    emergency_services = NULLIF(NULLIF(TRIM(@emergency_services),''),'NULL'),
    meets_criteria_for_birthing_friendly_designation = NULLIF(NULLIF(TRIM(@meets_criteria_for_birthing_friendly_designation),''),'NULL'),
    hospital_overall_rating = NULLIF(NULLIF(TRIM(@hospital_overall_rating),''),'NULL'),
    hospital_overall_rating_footnote = NULLIF(NULLIF(TRIM(@hospital_overall_rating_footnote),''),'NULL'),
    mort_group_measure_count = NULLIF(NULLIF(TRIM(@mort_group_measure_count),''),'NULL'),
    count_of_facility_mort_measures = NULLIF(NULLIF(TRIM(@count_of_facility_mort_measures),''),'NULL'),
    count_of_mort_measures_better = NULLIF(NULLIF(TRIM(@count_of_mort_measures_better),''),'NULL'),
    count_of_mort_measures_no_different = NULLIF(NULLIF(TRIM(@count_of_mort_measures_no_different),''),'NULL'),
    count_of_mort_measures_worse = NULLIF(NULLIF(TRIM(@count_of_mort_measures_worse),''),'NULL'),
    mort_group_footnote = NULLIF(NULLIF(TRIM(@mort_group_footnote),''),'NULL'),
    safety_group_measure_count = NULLIF(NULLIF(TRIM(@safety_group_measure_count),''),'NULL'),
    count_of_facility_safety_measures = NULLIF(NULLIF(TRIM(@count_of_facility_safety_measures),''),'NULL'),
    count_of_safety_measures_better = NULLIF(NULLIF(TRIM(@count_of_safety_measures_better),''),'NULL'),
    count_of_safety_measures_no_different = NULLIF(NULLIF(TRIM(@count_of_safety_measures_no_different),''),'NULL'),
    count_of_safety_measures_worse = NULLIF(NULLIF(TRIM(@count_of_safety_measures_worse),''),'NULL'),
    safety_group_footnote = NULLIF(NULLIF(TRIM(@safety_group_footnote),''),'NULL'),
    readm_group_measure_count = NULLIF(NULLIF(TRIM(@readm_group_measure_count),''),'NULL'),
    count_of_facility_readm_measures = NULLIF(NULLIF(TRIM(@count_of_facility_readm_measures),''),'NULL'),
    count_of_readm_measures_better = NULLIF(NULLIF(TRIM(@count_of_readm_measures_better),''),'NULL'),
    count_of_readm_measures_no_different = NULLIF(NULLIF(TRIM(@count_of_readm_measures_no_different),''),'NULL'),
    count_of_readm_measures_worse = NULLIF(NULLIF(TRIM(@count_of_readm_measures_worse),''),'NULL'),
    readm_group_footnote = NULLIF(NULLIF(TRIM(@readm_group_footnote),''),'NULL'),
    pt_exp_group_measure_count = NULLIF(NULLIF(TRIM(@pt_exp_group_measure_count),''),'NULL'),
    count_of_facility_pt_exp_measures = NULLIF(NULLIF(TRIM(@count_of_facility_pt_exp_measures),''),'NULL'),
    pt_exp_group_footnote = NULLIF(NULLIF(TRIM(@pt_exp_group_footnote),''),'NULL'),
    te_group_measure_count = NULLIF(NULLIF(TRIM(@te_group_measure_count),''),'NULL'),
    count_of_facility_te_measures = NULLIF(NULLIF(TRIM(@count_of_facility_te_measures),''),'NULL'),
    te_group_footnote = NULLIF(NULLIF(TRIM(@te_group_footnote),''),'NULL'),
    measure_name = NULLIF(NULLIF(TRIM(@measure_name),''),'NULL'),
    measure_id = NULLIF(NULLIF(TRIM(@measure_id),''),'NULL'),
    compared_to_national = NULLIF(NULLIF(TRIM(@compared_to_national),''),'NULL'),
    denominator = NULLIF(NULLIF(TRIM(@denominator),''),'NULL'),
    score = NULLIF(NULLIF(TRIM(@score),''),'NULL'),
    lower_estimate = NULLIF(NULLIF(TRIM(@lower_estimate),''),'NULL'),
    higher_estimate = NULLIF(NULLIF(TRIM(@higher_estimate),''),'NULL'),
    measure_start_date = NULLIF(NULLIF(TRIM(@measure_start_date),''),'NULL'),
    measure_end_date   = NULLIF(NULLIF(TRIM(@measure_end_date),''),'NULL'),
    number_of_discharges = NULLIF(NULLIF(TRIM(@number_of_discharges),''),'NULL'),
    excess_readmission_ratio = NULLIF(NULLIF(TRIM(@excess_readmission_ratio),''),'NULL'),
    predicted_readmission_rate = NULLIF(NULLIF(TRIM(@predicted_readmission_rate),''),'NULL'),
    expected_readmission_rate = NULLIF(NULLIF(TRIM(@expected_readmission_rate),''),'NULL'),
    number_of_readmissions = NULLIF(NULLIF(TRIM(@number_of_readmissions),''),'NULL'),
    start_date         = NULLIF(NULLIF(TRIM(@start_date),''),'NULL'),
    end_date           = NULLIF(NULLIF(TRIM(@end_date),''),'NULL');


#####4.1
USE hospital_performance_db;

CREATE TABLE hospital_info (
    hospital_id VARCHAR(6) PRIMARY KEY,
    hospital_name VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    state CHAR(2),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    zip_code VARCHAR(10),
    county VARCHAR(100),
    telephone_number VARCHAR(20),
    hospital_type VARCHAR(100),
    hospital_ownership VARCHAR(100),
    emergency_services VARCHAR(10),
    meets_criteria_for_birthing_friendly_designation VARCHAR(10),
    hospital_overall_rating VARCHAR(10),
    hospital_overall_rating_footnote VARCHAR(10)
);
#####4.2
USE hospital_performance_db;

CREATE TABLE measure_info (
    measure_id VARCHAR(50) PRIMARY KEY,
    measure_name VARCHAR(255)
);
#####4.3
USE hospital_performance_db;

CREATE TABLE hospital_performance (
    hospital_id VARCHAR(6),
    measure_id VARCHAR(50),
    compared_to_national VARCHAR(100),
    denominator INT,
    score DECIMAL(6,2),
    lower_estimate DECIMAL(6,2),
    higher_estimate DECIMAL(6,2),
    measure_start_date DATE,
    measure_end_date DATE,
    number_of_discharges INT,
    excess_readmission_ratio DECIMAL(6,4),
    predicted_readmission_rate DECIMAL(6,2),
    expected_readmission_rate DECIMAL(6,2),
    number_of_readmissions INT,
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (hospital_id, measure_id),
    FOREIGN KEY (hospital_id) REFERENCES hospital_info(hospital_id),
    FOREIGN KEY (measure_id) REFERENCES measure_info(measure_id)
);


#####5.1
USE hospital_performance_db;

INSERT INTO hospital_info (
    hospital_id,
    hospital_name,
    address,
    city,
    state,
    latitude,
    longitude,
    zip_code,
    county,
    telephone_number,
    hospital_type,
    hospital_ownership,
    emergency_services,
    meets_criteria_for_birthing_friendly_designation,
    hospital_overall_rating,
    hospital_overall_rating_footnote
)
SELECT DISTINCT
    hospital_id,
    hospital_name,
    address,
    city,
    state,
    latitude,
    longitude,
    zip_code,
    county,
    telephone_number,
    hospital_type,
    hospital_ownership,
    emergency_services,
    meets_criteria_for_birthing_friendly_designation,
    hospital_overall_rating,
    hospital_overall_rating_footnote
FROM staging_hospital_data;

#####5.2
USE hospital_performance_db;

INSERT INTO measure_info (measure_id, measure_name)
SELECT DISTINCT
    measure_id,
    measure_name
FROM staging_hospital_data
WHERE measure_id IS NOT NULL;

#####5.3
USE hospital_performance_db;

INSERT INTO hospital_performance (
    hospital_id,
    measure_id,
    compared_to_national,
    denominator,
    score,
    lower_estimate,
    higher_estimate,
    measure_start_date,
    measure_end_date,
    number_of_discharges,
    excess_readmission_ratio,
    predicted_readmission_rate,
    expected_readmission_rate,
    number_of_readmissions,
    start_date,
    end_date
)
SELECT
    hospital_id,
    measure_id,
    compared_to_national,
    denominator,
    score,
    lower_estimate,
    higher_estimate,
    measure_start_date,
    measure_end_date,
    number_of_discharges,
    excess_readmission_ratio,
    predicted_readmission_rate,
    expected_readmission_rate,
    number_of_readmissions,
    start_date,
    end_date
FROM staging_hospital_data;

#####6.1
USE hospital_performance_db;

SELECT COUNT(*) FROM hospital_info;
SELECT COUNT(*) FROM measure_info;
SELECT COUNT(*) FROM hospital_performance;









-- Creating Views
-- View 1: Hospital Basic Information 

USE hospital_performance_db;
CREATE VIEW vw_hospital_basic_info AS
SELECT 
    hospital_id,
    hospital_name,
    city,
    state,
    hospital_type,
    hospital_ownership,
    emergency_services,
    hospital_overall_rating
FROM hospital_info;

---

-- View 2: Measure Lookup View 

USE hospital_performance_db;

CREATE VIEW vw_measure_list AS
SELECT 
    measure_id,
    measure_name
FROM measure_info;

---

-- View 3: Performance Data 

USE hospital_performance_db;

CREATE VIEW vw_performance_data AS
SELECT 
    hospital_id,
    measure_id,
    score,
    compared_to_national,
    lower_estimate,
    higher_estimate,
    measure_start_date,
    measure_end_date
FROM hospital_performance;

---

-- View 4: Readmission Core Metrics

USE hospital_performance_db;

CREATE VIEW vw_readmission_core AS
SELECT 
    hospital_id,
    measure_id,
    number_of_discharges,
    excess_readmission_ratio,
    predicted_readmission_rate,
    expected_readmission_rate
FROM hospital_performance;

---

-- Creating Indexes (Performance Optimization)
-- Index 1: Optimize Lookups by hospital_id
USE hospital_performance_db;
CREATE INDEX idx_hp_hospital_id
ON hospital_performance(hospital_id);
---

-- Index 2: Optimize Lookups by measure_id
USE hospital_performance_db;
CREATE INDEX idx_hp_measure_id
ON hospital_performance(measure_id);
---

-- Index 3: Composite Index (hospital_id, measure_id)
CREATE INDEX idx_hp_hospital_measure
ON hospital_performance(hospital_id, measure_id);
SHOW INDEXES FROM hospital_performance;
---

-- Performance Testing of Queries with and without Indexes
-- Show existing indexes
SHOW INDEXES FROM hospital_performance;

-- Drop all indexes from hospital_performance to simulate non-indexed environment
USE hospital_performance_db;
ALTER TABLE hospital_performance
DROP INDEX idx_hp_hospital_id;

ALTER TABLE hospital_performance
DROP INDEX idx_hp_measure_id;

ALTER TABLE hospital_performance
DROP INDEX idx_hp_hospital_measure;

-- Show existing indexes
SHOW INDEXES FROM hospital_performance;

-- 3. Enable Profiling for Performance Testing
-- This allows MySQL to record execution time for each query:
USE hospital_performance_db;
SET profiling = 0;
SET profiling = 1;
---

-- Queries Tested
-- Query 1: ORDER BY Full Table (Baseline Test – Without Indexes)

USE hospital_performance_db;
SELECT *
FROM hospital_performance
ORDER BY measure_id;
-- View Execution time
SHOW PROFILES;
---

-- Query 2: GROUP BY Aggregation (Baseline Test – Without Indexes)
USE hospital_performance_db;
SELECT measure_id, COUNT(*) AS total_records
FROM hospital_performance
GROUP BY measure_id;
-- View Execution time
SHOW PROFILES;
---

-- Testing With Indexes (Optimized Performance)
-- Recreating all indexes after baseline testing

USE hospital_performance_db;
CREATE INDEX idx_hp_hospital_id
ON hospital_performance(hospital_id);

CREATE INDEX idx_hp_measure_id
ON hospital_performance(measure_id);

CREATE INDEX idx_hp_hospital_measure
ON hospital_performance(hospital_id, measure_id);

-- Confirm Indexes Were Created
SHOW INDEXES FROM hospital_performance;

USE hospital_performance_db;
SET profiling = 1;

-- Run ALL 2 Queries Again(this time WITH Indexes)
-- Query 1: ORDER BY (measure_id)

USE hospital_performance_db;
SELECT *
FROM hospital_performance
ORDER BY measure_id;
SHOW PROFILES;

---

-- Query 2 — GROUP BY (measure_id)
USE hospital_performance_db;
SELECT measure_id, COUNT(*) AS total_records
FROM hospital_performance
GROUP BY measure_id;

-- show execution time
SHOW PROFILES;

---

-- Final Cleanup: Restore Foreign Keys
USE hospital_performance_db;

ALTER TABLE hospital_performance
ADD CONSTRAINT hospital_performance_ibfk_1
FOREIGN KEY (hospital_id)
REFERENCES hospital_info(hospital_id);

ALTER TABLE hospital_performance
ADD CONSTRAINT hospital_performance_ibfk_2
FOREIGN KEY (measure_id)
REFERENCES measure_info(measure_id);


-- Analytical Quesries
-- Query 1: Top 10 Hospitals by Overall Rating
USE hospital_performance_db;
SELECT 
    hospital_name,
    city,
    state,
    CAST(hospital_overall_rating AS UNSIGNED) AS rating
FROM hospital_info
WHERE hospital_overall_rating REGEXP '^[0-9]+$'    -- removes 'Not Available'
ORDER BY rating DESC
LIMIT 10;


#Query 1.1 Top Hospitals Count, Total Hospitals, and Ratio by State
SELECT 
    state,
    COUNT(*) AS top_hospital_count,
    (
        SELECT COUNT(*) 
        FROM hospital_info hi2
        WHERE hi2.state = hospital_info.state
          AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
    ) AS total_hospital_count,
    ROUND(
        COUNT(*) / (
            SELECT COUNT(*) 
            FROM hospital_info hi2
            WHERE hi2.state = hospital_info.state
              AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
        ) * 100, 2
    ) AS ratio_percentage_of_top_hospitals
FROM hospital_info
WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  AND CAST(hospital_overall_rating AS UNSIGNED) = (
      SELECT MAX(CAST(hospital_overall_rating AS UNSIGNED))
      FROM hospital_info
      WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  )
GROUP BY state
ORDER BY ratio_percentage_of_top_hospitals DESC;



#Query 1.2 Top Hospitals Count, Total Hospitals, and Ratio by County , State
SELECT 
    state,
    county,
    COUNT(*) AS top_hospital_count,
    (
        SELECT COUNT(*) 
        FROM hospital_info hi2
        WHERE hi2.state = hospital_info.state
          AND hi2.county = hospital_info.county
          AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
    ) AS total_hospital_count,
    ROUND(
        COUNT(*) / (
            SELECT COUNT(*) 
            FROM hospital_info hi2
            WHERE hi2.state = hospital_info.state
              AND hi2.county = hospital_info.county
              AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
        ) * 100, 2
    ) AS ratio_percentage_of_top_hospitals
FROM hospital_info
WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  AND CAST(hospital_overall_rating AS UNSIGNED) = (
      SELECT MAX(CAST(hospital_overall_rating AS UNSIGNED))
      FROM hospital_info
      WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  )
GROUP BY state, county
ORDER BY ratio_percentage_of_top_hospitals DESC, top_hospital_count DESC;

---

-- Query 2: Worst 10 Hospitals by Overall Rating
USE hospital_performance_db;
SELECT 
    hospital_name,
    city,
    state,
    CAST(hospital_overall_rating AS UNSIGNED) AS rating
FROM hospital_info
WHERE hospital_overall_rating REGEXP '^[0-9]+$'   -- removes 'Not Available'
ORDER BY rating ASC
LIMIT 10;


###Query 2.1 Worst Hospitals Count, Total Hospitals, and Ratio by State
SELECT 
    state,
    COUNT(*) AS worst_hospital_count,
    (
        SELECT COUNT(*) 
        FROM hospital_info hi2
        WHERE hi2.state = hospital_info.state
          AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
    ) AS total_hospital_count,
    ROUND(
        COUNT(*) / (
            SELECT COUNT(*) 
            FROM hospital_info hi2
            WHERE hi2.state = hospital_info.state
              AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
        ) * 100, 2
    ) AS ratio_percentage_of_worst_hospitals
FROM hospital_info
WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  AND CAST(hospital_overall_rating AS UNSIGNED) = (
      SELECT MIN(CAST(hospital_overall_rating AS UNSIGNED))
      FROM hospital_info
      WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  )
GROUP BY state
ORDER BY ratio_percentage_of_worst_hospitals DESC, worst_hospital_count DESC;


### Query 2.2 Worst Hospitals Count, Total Hospitals, and Ratio by County + State
SELECT 
    state,
    county,
    COUNT(*) AS worst_hospital_count,
    (
        SELECT COUNT(*) 
        FROM hospital_info hi2
        WHERE hi2.state = hospital_info.state
          AND hi2.county = hospital_info.county
          AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
    ) AS total_hospital_count,
    ROUND(
        COUNT(*) / (
            SELECT COUNT(*) 
            FROM hospital_info hi2
            WHERE hi2.state = hospital_info.state
              AND hi2.county = hospital_info.county
              AND hi2.hospital_overall_rating REGEXP '^[0-9]+$'
        ) * 100, 2
    ) AS ratio_percentage_of_worst_hospitals
FROM hospital_info
WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  AND CAST(hospital_overall_rating AS UNSIGNED) = (
      SELECT MIN(CAST(hospital_overall_rating AS UNSIGNED))
      FROM hospital_info
      WHERE hospital_overall_rating REGEXP '^[0-9]+$'
  )
GROUP BY state, county
ORDER BY ratio_percentage_of_worst_hospitals DESC, worst_hospital_count DESC;


---

-- Query 3: High-Risk Hospitals (Readmission Ratio > 1.0)
USE hospital_performance_db;
SELECT 
    p.hospital_id, h.hospital_name, h.city, h.state, p.measure_id, p.excess_readmission_ratio
FROM hospital_performance p
JOIN hospital_info h 
    ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio > 1.0
ORDER BY p.excess_readmission_ratio DESC
LIMIT 10;
---

#Detect Valid Measures
USE hospital_performance_db;

SELECT DISTINCT measure_id
FROM staging_hospital_data
WHERE number_of_discharges IS NOT NULL
GROUP BY measure_id;
#('READM_30_CABG','READM_30_PN','READM_30_AMI','READM_30_HF','READM_30_COPD','READM_30_HIP_KNEE')


#3.a High-Risk Hospitals Grouped by Measure
SELECT 
    p.measure_id,
    h.state,
    h.city,
    h.hospital_name,
    p.hospital_id,
    p.excess_readmission_ratio
FROM hospital_performance p
JOIN hospital_info h 
    ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio > 1.0
ORDER BY p.measure_id ASC, p.excess_readmission_ratio DESC;



#3.b  top 20 High-Risk Hospitals Grouped by each measure
WITH valid_measures AS (
    SELECT DISTINCT measure_id
    FROM staging_hospital_data
    WHERE number_of_discharges IS NOT NULL
),
ranked AS (
    SELECT 
        p.hospital_id,
        h.hospital_name,
        h.state,
        h.county,
        h.city,
        p.measure_id,
        p.excess_readmission_ratio,
        ROW_NUMBER() OVER (
            PARTITION BY p.measure_id 
            ORDER BY p.excess_readmission_ratio DESC
        ) AS rn
    FROM hospital_performance p
    JOIN hospital_info h 
        ON p.hospital_id = h.hospital_id
    WHERE p.excess_readmission_ratio > 1.0
      AND p.measure_id IN (SELECT measure_id FROM valid_measures)
)
SELECT 
    hospital_id,
    hospital_name,
    state,
    county,
    city,
    MAX(CASE WHEN measure_id = 'READM_30_CABG'     THEN excess_readmission_ratio END) AS READM_30_CABG,
    MAX(CASE WHEN measure_id = 'READM_30_PN'       THEN excess_readmission_ratio END) AS READM_30_PN,
    MAX(CASE WHEN measure_id = 'READM_30_AMI'      THEN excess_readmission_ratio END) AS READM_30_AMI,
    MAX(CASE WHEN measure_id = 'READM_30_HF'       THEN excess_readmission_ratio END) AS READM_30_HF,
    MAX(CASE WHEN measure_id = 'READM_30_COPD'     THEN excess_readmission_ratio END) AS READM_30_COPD,
    MAX(CASE WHEN measure_id = 'READM_30_HIP_KNEE' THEN excess_readmission_ratio END) AS READM_30_HIP_KNEE
FROM ranked
WHERE rn <= 20
GROUP BY hospital_id, hospital_name, state, county, city
ORDER BY hospital_name;



-- Query 4: State-by-State Summary of Average Performance Score
USE hospital_performance_db;
SELECT 
    h.state,
    ROUND(AVG(p.score), 2) AS avg_performance_score,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN hospital_info h
    ON p.hospital_id = h.hospital_id
WHERE p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY h.state
ORDER BY avg_performance_score DESC;

#4.a County by County Summary of Average Performance Score
SELECT 
    h.state,
    h.county,
    ROUND(AVG(p.score), 2) AS avg_performance_score,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN hospital_info h
    ON p.hospital_id = h.hospital_id
WHERE p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY h.state, h.county
ORDER BY avg_performance_score DESC;


#4.a
SELECT 
    h.hospital_ownership,
    ROUND(AVG(CASE WHEN h.hospital_type = 'Acute Care Hospitals' 
                   THEN p.score END), 2) AS acute_avg_mortality_score,
    COUNT(CASE WHEN h.hospital_type = 'Acute Care Hospitals' 
               THEN p.score END) AS acute_total_records,
    ROUND(AVG(CASE WHEN h.hospital_type = 'Critical Access Hospitals' 
                   THEN p.score END), 2) AS critical_avg_mortality_score,
    COUNT(CASE WHEN h.hospital_type = 'Critical Access Hospitals' 
               THEN p.score END) AS critical_total_records,
    ROUND(
        (AVG(CASE WHEN h.hospital_type = 'Critical Access Hospitals' 
                  THEN p.score END) -
         AVG(CASE WHEN h.hospital_type = 'Acute Care Hospitals' 
                  THEN p.score END)), 2
    ) AS difference
FROM hospital_performance p
JOIN hospital_info h 
    ON p.hospital_id = h.hospital_id
WHERE p.measure_id LIKE 'MORT%'
  AND p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY h.hospital_ownership
ORDER BY difference DESC;


#Critical Access Hospitals tend to serve rural or underserved areas, often with fewer resources, which may explain consistently higher mortality scores.
#Acute Care Hospitals benefit from larger patient volumes, more specialized staff, and better infrastructure, leading to lower mortality scores across ownership types.
---

-- Query 5: Mortality Performance by Hospital Type and Ownership
USE hospital_performance_db;
SELECT 
    h.hospital_type,
    h.hospital_ownership,
    ROUND(AVG(p.score), 2) AS avg_mortality_score,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN hospital_info h
    ON p.hospital_id = h.hospital_id
WHERE p.measure_id LIKE 'MORT%'
  AND p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'   -- keeps only valid numeric mortality scores
GROUP BY h.hospital_type, h.hospital_ownership
ORDER BY avg_mortality_score DESC;

---
-- Query 6: Hospitals Compared Against National Benchmarks
USE hospital_performance_db;
SELECT 
    h.hospital_name, h.city, h.state, p.measure_id, p.score, p.compared_to_national
FROM hospital_performance p
JOIN hospital_info h
    ON p.hospital_id = h.hospital_id
WHERE p.compared_to_national LIKE '%Better%'
   OR p.compared_to_national LIKE '%Worse%'
   OR p.compared_to_national LIKE '%No Different%'
ORDER BY FIELD(p.compared_to_national, 
          'Better than the National Rate',
          'No Different than the National Rate',
          'Worse than the National Rate'),
    p.score DESC;
---

-- Query 7: Mortality Performance by Hospital Size (Do larger hospitals perform better?)
USE hospital_performance_db;
SELECT h.hospital_ownership, h.hospital_type, COUNT(h.hospital_id) AS 
       hospital_count, AVG(p.score) AS avg_score
FROM hospital_performance p
JOIN hospital_info h ON p.hospital_id = h.hospital_id
JOIN measure_info m ON p.measure_id = m.measure_id
WHERE m.measure_name LIKE '%Mortality%'
GROUP BY h.hospital_ownership, h.hospital_type
ORDER BY avg_score DESC;


SELECT 
    h.hospital_ownership,
    h.hospital_type,
    COUNT(DISTINCT h.hospital_id) AS hospital_count,
    ROUND(AVG(CASE WHEN m.measure_id = 'MORT_30_AMI'  THEN p.score END), 2) AS MORT_30_AMI,
    ROUND(AVG(CASE WHEN m.measure_id = 'MORT_30_HF'   THEN p.score END), 2) AS MORT_30_HF,
    ROUND(AVG(CASE WHEN m.measure_id = 'MORT_30_PN'   THEN p.score END), 2) AS MORT_30_PN
FROM hospital_performance p
JOIN hospital_info h 
    ON p.hospital_id = h.hospital_id
JOIN measure_info m 
    ON p.measure_id = m.measure_id
WHERE m.measure_name LIKE '%Mortality%'
  AND p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY h.hospital_ownership, h.hospital_type
ORDER BY h.hospital_ownership, h.hospital_type;
---

-- Query 8: Geographic Pattern (Average Readmission Rate by State)  
USE hospital_performance_db;
SELECT h.state, AVG(p.excess_readmission_ratio) AS avg_readmission
FROM hospital_performance p
JOIN hospital_info h ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio IS NOT NULL
GROUP BY h.state
ORDER BY avg_readmission DESC;


SELECT 
    h.state,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_AMI'      THEN p.excess_readmission_ratio END), 3) AS READM_30_AMI,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_HF'       THEN p.excess_readmission_ratio END), 3) AS READM_30_HF,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_PN'       THEN p.excess_readmission_ratio END), 3) AS READM_30_PN,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_COPD'     THEN p.excess_readmission_ratio END), 3) AS READM_30_COPD,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_CABG'     THEN p.excess_readmission_ratio END), 3) AS READM_30_CABG,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_HIP_KNEE' THEN p.excess_readmission_ratio END), 3) AS READM_30_HIP_KNEE
FROM hospital_performance p
JOIN hospital_info h 
    ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio IS NOT NULL
GROUP BY h.state
ORDER BY h.state;
---


---

-- Query 10: States With the Highest Readmission Ratios (These states may need policy intervention.)
USE hospital_performance_db;
SELECT 
    h.state,
    ROUND(AVG(p.excess_readmission_ratio), 3) AS avg_readmission_ratio,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN hospital_info h
    ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio IS NOT NULL
GROUP BY h.state
ORDER BY avg_readmission_ratio DESC;



SELECT 
    h.state,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_AMI'      THEN p.excess_readmission_ratio END), 3) AS READM_30_AMI,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_HF'       THEN p.excess_readmission_ratio END), 3) AS READM_30_HF,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_PN'       THEN p.excess_readmission_ratio END), 3) AS READM_30_PN,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_COPD'     THEN p.excess_readmission_ratio END), 3) AS READM_30_COPD,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_CABG'     THEN p.excess_readmission_ratio END), 3) AS READM_30_CABG,
    ROUND(AVG(CASE WHEN p.measure_id = 'READM_30_HIP_KNEE' THEN p.excess_readmission_ratio END), 3) AS READM_30_HIP_KNEE,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN hospital_info h 
    ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio IS NOT NULL
GROUP BY h.state
ORDER BY READM_30_AMI DESC;  -- or change to another measure for sorting
---

-- Query 11: Readmission Rates by Hospital Ownership
USE hospital_performance_db;
SELECT 
    h.hospital_ownership,
    p.excess_readmission_ratio
FROM hospital_performance p
JOIN hospital_info h
    ON p.hospital_id = h.hospital_id
WHERE p.excess_readmission_ratio IS NOT NULL;

---
-- Performance by Clinical Measure
USE hospital_performance_db;
SELECT 
    m.measure_name,
    AVG(p.score) AS avg_score
FROM hospital_performance p
JOIN measure_info m USING (measure_id)
GROUP BY m.measure_name
ORDER BY avg_score DESC;

-- Step 1: Overall category averages
SELECT 
    CASE 
        WHEN m.measure_id LIKE 'READM%' THEN 'READM'
        WHEN m.measure_id LIKE 'MORT%'  THEN 'MORT'
        ELSE 'OTHER'
    END AS measure_category,
    ROUND(AVG(p.score), 2) AS avg_score,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN measure_info m USING (measure_id)
WHERE p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY measure_category
ORDER BY avg_score DESC;

-- Step 2: Sub‑measure breakdown within each category
SELECT 
    CASE 
        WHEN m.measure_id LIKE 'READM%' THEN 'READM'
        WHEN m.measure_id LIKE 'MORT%'  THEN 'MORT'
        ELSE 'OTHER'
    END AS measure_category,
    m.measure_id,
    m.measure_name,
    ROUND(AVG(p.score), 2) AS avg_score,
    COUNT(*) AS total_records
FROM hospital_performance p
JOIN measure_info m USING (measure_id)
WHERE p.score REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY measure_category, m.measure_id, m.measure_name
ORDER BY measure_category, avg_score DESC;
---







