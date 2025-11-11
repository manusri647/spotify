SELECT * FROM database1.spotify_churn_dataset;

SELECT COUNT(*) AS total_users
FROM spotify_churn_dataset;

SELECT 
  is_churned,
  COUNT(*) AS user_count
FROM spotify_churn_dataset
GROUP BY is_churned;

SELECT 
  subscription_type,
  AVG(listening_time) AS avg_listening_time
FROM spotify_churn_dataset
GROUP BY subscription_type;

SELECT 
  country,
  COUNT(*) AS churned_users
FROM spotify_churn_dataset
WHERE is_churned = 1
GROUP BY country
ORDER BY churned_users DESC
LIMIT 1;

SELECT 
  is_churned,
  AVG(skip_rate) AS avg_skip_rate
FROM spotify_churn_dataset
GROUP BY is_churned;

SELECT 
  device_type,
  COUNT(*) AS user_count
FROM spotify_churn_dataset
WHERE subscription_type = 'Premium'
GROUP BY device_type
ORDER BY user_count DESC
LIMIT 1;

SELECT 
  AVG(ads_listened_per_week) AS avg_ads_per_week
FROM spotify_churn_dataset
WHERE subscription_type = 'Free';

SELECT country,
  AVG(songs_played_per_day) AS avg_songs_played
FROM spotify_churn_dataset
WHERE is_churned = 1
GROUP BY country
ORDER BY avg_songs_played DESC;

SELECT 
  (SUM(CASE WHEN offline_listening = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS percent_offline_users
FROM spotify_churn_dataset;

SELECT 
  subscription_type,
  (SUM(CASE WHEN is_churned = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS churn_rate_percent
FROM spotify_churn_dataset
GROUP BY subscription_type
ORDER BY churn_rate_percent ASC;




