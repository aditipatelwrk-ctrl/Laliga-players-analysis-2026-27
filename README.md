
# LaLiga 2026–27 | Player Performance & Market Value Analysis

## Project Overview

This project explores LaLiga 2026–27 player statistics to understand individual performance, attacking contributions, playing time and market value.

I started with 501 player records and cleaned the data before building position-specific performance scores and combining player statistics with market-value information.

The goal was to go beyond simply identifying the players with the most goals and explore who performs well relative to their position, playing time and market value.

## Key Findings

- **Raphinha** leads the G+A per 90 analysis with 1.94.
- Raphinha also records the highest performance score in the analysis at 93.17.
- **Mariano** appears in the top 10 for performance score and ranks fourth in G+A per 90.
- **Fortuño** ranks highest in the calculated performance-per-€-million metric.
- **Marc Bartra** records a defender performance score of 86.35, with a market value of €900,000.

## Interactive Dashboards

**Player Performance Dashboard:**  
[View Player Performance Dashboard](https://public.tableau.com/app/profile/aditi.patel2631/viz/Laliga2026-27playerperformance/Dashboard2)

**Market Value Dashboard:**  
[View Market Value Dashboard](https://public.tableau.com/app/profile/aditi.patel2631/viz/LaLiga202627MarketValue/Dashboard3)

## Dashboards 

### Position-wise Performance
![Position-wise Performance](images/position-wise-performance.webp)

### Top 10 Goal Scorers
![Top 10 Goal Scorers](images/top-10-goal-scorers.png)

### Top Attacking Contributors per 90
![Top Attacking Contributors per 90](images/top-attacking-contributors-per-90.webp)

### Market Value vs Performance
![Market Value vs Performance](images/market-value-vs-performance.webp)

### Value for Money
![Value for Money](images/value-for-money.webp)

### Top 10 Market Values
![Top 10 Market Values](images/top-10-market-values.webp)

## Questions This Project Answers

### 1. Who performs best in each position?

I created position-specific performance scores for goalkeepers, defenders, midfielders and forwards. These scores help compare players within their respective positions. The dashboard includes an overall top 10, which can also be filtered by position.

### 2. Who contributes the most goals and assists per 90 minutes?

The G+A per 90 analysis highlights players with the strongest attacking contributions relative to their playing time. Raphinha leads this metric with **1.94 goal contributions per 90 minutes**.

### 3. Which players produce strong numbers despite playing fewer minutes?

The Hidden Talent bubble chart helps identify players with high G+A per 90 and comparatively fewer minutes. It provides a way to explore potential under-the-radar performers rather than looking only at players with the most appearances.

### 4. Does a higher market value mean better performance?

The Market Value vs Performance dashboard compares each player's market value with their performance score. The visual shows that some lower-value players achieve competitive performance scores. A correlation analysis would be needed before drawing a statistical conclusion.

### 5. Which players offer the most performance for their price?

The Value for Money analysis compares performance against market value. Fortuño ranks highest in the calculated performance-per-€-million metric. However, this measure naturally favours players with very low market values, so it should be interpreted with that limitation in mind.

## Dataset & Data Preparation

- **Initial dataset:** 501 players
- **Teams:** 20
- **Original columns:** 53
- **Final dataset:** 272 players and 56 columns
- **Playing-time filter:** Minimum 500 minutes

### Final Position Distribution

| Position | Players |
|---|---:|
| Midfielders | 113 |
| Defenders | 96 |
| Forwards | 41 |
| Goalkeepers | 22 |
| **Total** | **272** |

## Data Cleaning & Transformation

The preparation process involved:

- Removing ranking and duplicate statistics columns.
- Standardising club names and nationality codes.
- Creating a primary-position column for consistent position-based analysis.
- Filtering out players with fewer than 500 minutes.
- Creating per-90 metrics to make player comparisons more meaningful.
- Integrating Transfermarkt market-value data using player names and club information.
- Reviewing uncertain matches rather than automatically accepting every match.
- Retaining missing market values as missing instead of treating them as zero.

The final dataset contains 45 players without an available market value. These players cannot be included in market-value-based comparisons.

## Performance Scoring Methodology

I developed separate weighted performance scores for each position because the responsibilities of a goalkeeper are different from those of a defender, midfielder or forward.

The scoring model uses selected performance metrics and percentile-based comparisons to rank players within the dataset.

The metrics include:

- **Goalkeepers:** Save percentage, clean-sheet percentage, goals against per 90 and win percentage.
- **Defenders:** Tackles, interceptions, attacking contributions, crosses and cards.
- **Midfielders:** Goal contributions, tackles, interceptions, shots on target and crosses.
- **Forwards:** Goals, assists, shots on target, goals per shot and non-penalty goals.

The scores are based on my chosen metric weights and are intended for comparison within this dataset. They are not official football ratings.

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQLite / SQL
- Tableau

## Limitations

- Performance-score weights are selected by me and can influence player rankings.
- Per-90 statistics do not account for every aspect of a player's contribution.
- Market values are not available for every player.
- Performance per € million naturally favours players with lower market values.
- Team strength can influence statistics such as tackles, goals conceded and win percentage.
- The relationship between market value and performance has not yet been statistically tested.

## What I Learned

This project helped me understand that data analysis involves more than cleaning a dataset and creating charts.

Combining two datasets required careful matching and review. Building performance scores also made me think about which metrics matter for different positions and how the choice of weights affects the final rankings.

Most importantly, I learned to question what a metric actually tells us instead of accepting every ranking at face value.

And yes, there were quite a few late nights between cleaning the data, fixing errors and getting the dashboards right.
