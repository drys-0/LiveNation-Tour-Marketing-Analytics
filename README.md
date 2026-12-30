# Live Nation Tour Marketing Analysis

A small practice project that compares ad spend with ticket revenue for five concerts, using MySQL and Power BI.

**The data is a small sample for practice.** It is not real Live Nation sales or marketing data, and this project is not affiliated with Live Nation.

## Question

Does ad spend line up with ticket revenue for each concert?

## What's here

| File | What it is |
|---|---|
| `schema.sql` | MySQL tables for concerts, ad spend and ticket sales |
| `clean_events_dim.csv` | 5 concerts at 3 venues in the New York area |
| `clean_marketing_ad_spend.csv` | 8 ad placements across 4 channels: paid Meta social, Spotify audio, local radio and flyers |
| `clean_ticket_sales_fact.csv` | 8 ticket purchases |
| `LiveNation_Northeast_Tour_Dashboard.pbix` | One-page Power BI dashboard |

## How it works

1. `schema.sql` defines three tables that share an `event_id`.
2. Power BI loads the three CSV files directly and links ad spend and ticket sales to concerts in a star schema.
3. A DAX measure calculates marketing ROI: (revenue - ad cost) / ad cost.
4. The dashboard shows total revenue, ad spend and tickets sold, plus a table by artist and channel.

## Result

The sample has $49,000 of ad spend and $2,198 of ticket revenue, an ROI of about -96%. That comes from having only 8 purchases, so it says nothing about real concert marketing.

## Limits

- ROI by channel is not reliable. Ticket sales do not record which ad led to them, so each concert's revenue repeats under every channel. ROI by concert is not affected.
- One concert (EV-105) has no ad spend, so its ROI cannot be calculated. The dashboard shows it as 0.
- MySQL holds the table design only. The repository has no load or analysis queries yet.
