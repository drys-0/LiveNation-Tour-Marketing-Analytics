CREATE DATABASE IF NOT EXISTS livenation_db;
USE livenation_db;

Create TABLE events_dim (
event_id VARCHAR(50),
artist_name VARCHAR(150),
music_genre VARCHAR(100),
venue_name VARCHAR(100),
ticket_capacity VARCHAR(50),
base_ticket_price VARCHAR(50)
);

CREATE TABLE marketing_ad_spend (
ad_id VARCHAR(10),
event_id VARCHAR(10),
media_channel VARCHAR(100),
invoice_cost NUMERIC(10,2),
total_impressions INT
);

CREATE TABLE ticket_sales_fact (
transaction_id VARCHAR(10),
event_id VARCHAR(10),
fan_age_group VARCHAR(20),
fan_zip_code VARCHAR(10),
tickets_purchased INT,
promo_code_used Varchar(5),
revenue_generated NUMERIC(10,2)
);


