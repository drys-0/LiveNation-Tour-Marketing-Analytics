CREATE DATABASE IF NOT EXISTS livenation_db;
USE livenation_db;

-- One row per concert
CREATE TABLE events_dim (
    event_id          VARCHAR(10)   PRIMARY KEY,
    artist_name       VARCHAR(150)  NOT NULL,
    music_genre       VARCHAR(100),
    venue_name        VARCHAR(100),
    ticket_capacity   INT,
    base_ticket_price NUMERIC(10,2)
);

-- One row per ad placement
CREATE TABLE marketing_ad_spend (
    ad_id             VARCHAR(10)   PRIMARY KEY,
    event_id          VARCHAR(10)   NOT NULL,
    media_channel     VARCHAR(100),
    invoice_cost      NUMERIC(10,2),
    total_impressions INT,
    FOREIGN KEY (event_id) REFERENCES events_dim (event_id)
);

-- One row per ticket purchase
CREATE TABLE ticket_sales_fact (
    transaction_id    VARCHAR(10)   PRIMARY KEY,
    event_id          VARCHAR(10)   NOT NULL,
    fan_age_group     VARCHAR(20),
    fan_zip_code      VARCHAR(10),  -- text, so leading zeros are kept (07073)
    tickets_purchased INT,
    promo_code_used   VARCHAR(5),
    revenue_generated NUMERIC(10,2),
    FOREIGN KEY (event_id) REFERENCES events_dim (event_id)
);
