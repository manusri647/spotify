📁 Project Overview

This project focuses on analyzing Spotify user data to understand churn behavior, subscription patterns, and listening activity using SQL.
The analysis aims to uncover insights into how user engagement, subscription type, and demographics influence user retention and churn rate.

🧠 Objective

To identify key factors contributing to user churn and provide actionable insights for improving user engagement and retention on Spotify.

🧾 Dataset Description

Dataset name: spotify_churn_dataset
Database: database1

The dataset includes columns such as:

user_id – Unique identifier for each Spotify user

country – User’s country

subscription_type – Free or Premium account

is_churned – 1 if user has churned, 0 if retained

listening_time – Average listening time (in minutes or hours)

songs_played_per_day – Number of songs played daily

skip_rate – Percentage of skipped tracks

ads_listened_per_week – Number of ads heard by Free users

offline_listening – Binary flag for offline music access

device_type – Type of device used (Mobile, Desktop, etc.)

⚙️ SQL Operations Performed
Analysis	Purpose	SQL Query Used
Total user count	To find the total number of users	SELECT COUNT(*) AS total_users FROM spotify_churn_dataset;
Churn distribution	To compare churned vs. active users	SELECT is_churned, COUNT(*) FROM spotify_churn_dataset GROUP BY is_churned;
Listening time by subscription	To analyze engagement levels	SELECT subscription_type, AVG(listening_time) FROM spotify_churn_dataset GROUP BY subscription_type;
Country with highest churn	To identify geographic churn hotspots	SELECT country, COUNT(*) FROM spotify_churn_dataset WHERE is_churned=1 GROUP BY country ORDER BY churned_users DESC LIMIT 1;
Skip rate by churn status	To examine if skipping songs correlates with churn	SELECT is_churned, AVG(skip_rate) FROM spotify_churn_dataset GROUP BY is_churned;
Device usage (Premium users)	To find the most used device among Premium users	SELECT device_type, COUNT(*) FROM spotify_churn_dataset WHERE subscription_type='Premium' GROUP BY device_type ORDER BY user_count DESC LIMIT 1;
Ads engagement (Free users)	To measure Free users’ ad exposure	SELECT AVG(ads_listened_per_week) FROM spotify_churn_dataset WHERE subscription_type='Free';
Churned users’ activity by country	To see song activity patterns of churned users	SELECT country, AVG(songs_played_per_day) FROM spotify_churn_dataset WHERE is_churned=1 GROUP BY country;
Offline listening percentage	To calculate % of users who use offline mode	SELECT (SUM(CASE WHEN offline_listening=1 THEN 1 ELSE 0 END)*100.0/COUNT(*)) AS percent_offline_users FROM spotify_churn_dataset;
Churn rate by subscription	To compare churn rate between Free & Premium users	SELECT subscription_type, (SUM(CASE WHEN is_churned=1 THEN 1 ELSE 0 END)*100.0/COUNT(*)) AS churn_rate_percent FROM spotify_churn_dataset GROUP BY subscription_type;
📊 Key Insights

Premium users have significantly higher average listening time compared to Free users.

Free users experience a higher churn rate, influenced by ad exposure and limited features.

Skip rate tends to be higher among churned users, suggesting lower satisfaction.

Offline listening is a strong indicator of user loyalty (lower churn).

Certain countries show higher churn activity, which may indicate regional engagement challenges.

🚀 Tools & Technologies

SQL (MySQL / PostgreSQL compatible) – For data analysis and querying

Power BI / Tableau (optional) – For visualization of SQL results

Excel / CSV – For data validation and summary exports

📈 Potential Dashboard Metrics (for Power BI)

Total Users

Churned vs. Active Users

Churn Rate by Subscription Type

Average Listening Time by User Type

Top Countries by Churn

Device Usage Distribution (Premium Users)

Ad Engagement for Free Users

Offline Listening Percentage

💡 Business Impact

The analysis can help Spotify’s retention and marketing teams to:

Identify at-risk users based on listening behavior.

Develop targeted campaigns for Free users likely to churn.

Optimize the Premium upgrade strategy based on device and engagement data.

Improve user experience and reduce churn through data-driven decisions.

👤 Author

Manu Sri AL & DS
📚 Data Analyst | SQL | Power BI | Python | Data Storytelling
