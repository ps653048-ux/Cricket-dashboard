# create database cricket;

select * from cricket_dataset_cleaned_file;

-- Meaning full insights from the dataset .

-- 1 Which is the strongest teams historically.
SELECT 
    match_winner, COUNT(*) AS total_wins
FROM
    cricket_dataset_cleaned_file
GROUP BY match_winner
ORDER BY total_wins DESC
LIMIT 5;

-- Does winning toss matter?
SELECT 
    toss_decision,
    COUNT(*) AS matches,
    SUM(CASE
        WHEN toss_winner = match_winner THEN 1
        ELSE 0
    END) AS toss_win_is_match_win,
    ROUND(100 * SUM(CASE
                WHEN toss_winner = match_winner THEN 1
                ELSE 0
            END) / COUNT(*),
            2) AS probability
FROM
    cricket_dataset_cleaned_file
WHERE
    toss_decision IS NOT NULL
GROUP BY toss_decision;

-- Most dominant win run victory  count is 2

SELECT 
    *
FROM
    cricket_dataset_cleaned_file
WHERE
    win_by_runs = (SELECT 
            MAX(win_by_runs)
        FROM
            cricket_dataset_cleaned_file);
            
-- Most dominant win  victory by wickets  count is 50

SELECT 
   *
FROM
    cricket_dataset_cleaned_file
WHERE
    win_by_wickets = (SELECT 
            MAX(win_by_wickets)
        FROM
            cricket_dataset_cleaned_file);

-- season wise winning teams 
with cte as (
select season_id , match_winner , count(*) as wins ,
row_number() over (partition by season_id order by count(*) desc) as rn
 from cricket_dataset_cleaned_file
group by season_id , match_winner 
order by season_id , wins desc)
select season_id , match_winner , wins from cte
where rn=1;

-- Which city is hosting most matches?  Mumbai top par hai the kolkata.
SELECT 
    city, COUNT(*) AS matches
FROM
    cricket_dataset_cleaned_file
GROUP BY city
ORDER BY matches DESC;

-- Chase vs Defend Success Rate?  chasing has higher winning rate.
SELECT 
    CASE
        WHEN win_by_wickets IS NOT NULL THEN 'chased'
        WHEN win_by_runs IS NOT NULL THEN 'defend'
    END AS win_type,
    COUNT(*) AS total
FROM
    cricket_dataset_cleaned_file
GROUP BY win_type
ORDER BY total DESC;
  
  -- Most Competative matches

SELECT 
    *
FROM
    cricket_dataset_cleaned_file
WHERE
    win_by_runs <= 2 OR win_by_wickets = 1
ORDER BY season_id;

-- Team head - to- head count
SELECT 
    team1, team2, COUNT(*) AS total_matches
FROM
    cricket_dataset_cleaned_file
WHERE
    team1 < team2
GROUP BY team1 , team2
ORDER BY total_matches DESC;
