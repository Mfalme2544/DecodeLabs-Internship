-- ====================================================================
-- DECODELABS DATA ANALYTICS TRACK: PROJECT 3 (SQL DATA ANALYSIS)
-- Batch: 2026 | Milestone Submission
-- ====================================================================

-- --------------------------------------------------------------------
-- PHASE 1: HIGH-VOLUME DATA FILTERING (WHERE & PATTERN MATCHING)
-- --------------------------------------------------------------------

-- Question 1: Isolate high-earning tech talent (Numeric Thresholds)
-- Extracts all interns who earn a Salary of 50,000 or more, sorted by highest earner.
SELECT Intern_ID, Name, Role, Salary
FROM Interns
WHERE Salary >= 50000
ORDER BY Salary DESC;


-- Question 2: Audit specific communication channels (String Wildcards)
-- Finds all interns using a personal Google account (@gmail.com) for corporate updates.
SELECT Name, Department, Email
FROM Interns
WHERE Email LIKE '%@gmail.com';


-- --------------------------------------------------------------------
-- PHASE 2: CATEGORY COLLAPSE & METRICS (GROUP BY & AGGREGATIONS)
-- --------------------------------------------------------------------

-- Question 3: Structural Breakdown by Operational Role
-- Computes the workforce distribution, total investment, and average performance per professional Role.
SELECT 
    Role,
    COUNT(Intern_ID) AS Total_Interns,
    SUM(Salary) AS Total_Salary_Investment,
    ROUND(AVG(Performance_Score), 2) AS Average_Performance
FROM Interns
GROUP BY Role
ORDER BY Total_Interns DESC;


-- Question 4: Departmental Efficiency Deep-Dive
-- Analyzes macro metrics grouped by Department to highlight operational performance.
SELECT 
    Department,
    COUNT(*) AS Active_Headcount,
    ROUND(AVG(Salary), 2) AS Average_Salary,
    MAX(Performance_Score) AS Peak_Performance
FROM Interns
GROUP BY Department;