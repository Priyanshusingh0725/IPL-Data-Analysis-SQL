-- 1. Total number of matches played in each season
SELECT season,COUNT(id) AS number_of_matches FROM mydb.matches
GROUP BY season ;

-- 2. Top 5 run-scorers (batsmen) overall
SELECT batter,SUM(batsman_runs) AS run_scored FROM mydb.deliveries
GROUP BY batter 
ORDER BY run_scored DESC LIMIT 5 ;

--  3. Top 5 wicket-takers overall
SELECT bowler,COUNT(is_wicket) AS total_wicket FROM mydb.deliveries
GROUP BY bowler ORDER BY total_wicket DESC LIMIT 5 ;

-- 4. Most successful team (by wins)
SELECT winner,COUNT(winner) AS matches_won FROM mydb.matches
GROUP BY winner 
ORDER BY matches_won DESC LIMIT 1 ;

-- 5. Number of times each team won the toss and the match
SELECT toss_winner,COUNT(winner) AS won FROM mydb.matches
WHERE toss_winner=winner
GROUP BY toss_winner ; 

-- 6. Number of matches where Duckworth-Lewis method was used
SELECT COUNT(*)  FROM mydb.matches
WHERE method = 'D/L';

-- 7.Player with most Player of the Match awards
SELECT player_of_match,COUNT(player_of_match) AS times_won FROM mydb.matches 
GROUP BY player_of_match 
ORDER BY times_won 
DESC LIMIT 5 ;

-- 8. Number of centuries (batsman scoring 100+ runs in a match)
WITH t AS (
SELECT match_id,batter,SUM(batsman_runs) AS total_run FROM mydb.deliveries
GROUP BY match_id,batter
HAVING total_run >= 100 )
SELECT COUNT(batter) as total_century FROM t ;

-- 9. Which venue hosted the most matches?
SELECT venue,COUNT(venue) AS total_match_hosted FROM mydb.matches
GROUP BY venue ORDER BY total_match_hosted DESC ;

-- 10. Which batsman hit the most sixes in IPL history?
SELECT batter,COUNT(total_runs) AS 'total_sixes' FROM mydb.deliveries
WHERE total_runs = 6 AND batsman_runs =6
GROUP BY batter 
ORDER BY total_sixes DESC LIMIT 1 ;

-- HARD LEVEL 
-- 1. Find the match where the highest number of wickets fell (both innings combined).
SELECT match_id,SUM(is_wicket) AS 'total_wickets' FROM mydb.deliveries
GROUP BY match_id 
ORDER BY total_wickets DESC LIMIT 1;

-- 2. Top 5 bowlers with the best economy rate (min 100 overs bowled).
SELECT bowler,(SUM(total_runs)/(COUNT(bowler)/6)) AS ECONOMY FROM mydb.deliveries
GROUP BY bowler 
HAVING COUNT(bowler)/6 >= 100
ORDER BY ECONOMY ASC LIMIT 1;

-- 3. Find the batsman with the best strike rate (min 500 balls faced).
SELECT batter,(SUM(batsman_runs)/COUNT(batsman_runs))*100 AS strike_rate FROM mydb.deliveries
GROUP BY batter 
HAVING COUNT(batsman_runs) >= 500
ORDER BY strike_rate DESC LIMIT 5 ;









