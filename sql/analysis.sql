USE FootballDB;

SELECT TOP 5 * FROM matches;

USE FootballDB;

-- أكتر الدوريات في عدد الأهداف
SELECT 
    league_name,
    COUNT(*) AS total_matches,
    SUM(total_goals) AS total_goals,
    CAST(AVG(CAST(total_goals AS FLOAT)) AS DECIMAL(10,2)) AS avg_goals_per_match
FROM matches
GROUP BY league_name
ORDER BY avg_goals_per_match DESC;
-- أكتر الفرق فوزاً في الدوري الإنجليزي
SELECT 
    home_team_name AS team_name,
    COUNT(*) AS total_wins
FROM matches
WHERE result = 'Home Win'
AND league_name = 'England Premier League'
GROUP BY home_team_name
ORDER BY total_wins DESC;
-- أعلى المواسم في عدد الأهداف
SELECT 
    season,
    SUM(total_goals) AS total_goals,
    COUNT(*) AS total_matches,
    CAST(AVG(CAST(total_goals AS FLOAT)) AS DECIMAL(10,2)) AS avg_goals
FROM matches
GROUP BY season
ORDER BY avg_goals DESC;
-- نسبة نتائج المباريات
SELECT 
    result,
    COUNT(*) AS total,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(10,2)) AS percentage
FROM matches
GROUP BY result
ORDER BY total DESC;