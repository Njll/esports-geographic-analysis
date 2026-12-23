# Global Esports Market: Geographic Distribution Analysis

An end-to-end data analysis examining the geographic distribution, market scale, and prize-earning efficiency of esports organizations worldwide.

## Project Overview
- **Scope:** 998 esports organizations across 75 countries
- **Total Prize Earnings Analyzed:** $1.17 billion
- **Data Sources:** esportsearnings and Liquipedia
- **Key Fields:** Organizations, countries, prize earnings, and rosters

## Key Findings
1. **Market Scale Drives Total Earnings (r = 0.76, R² = 58.5%):**
   Countries with a higher concentration of organizations capture significantly larger shares of total prize money—led by the **USA** (125 organizations, $231.3M) and **China** (47 organizations, $207.4M).
2. **Volume Does Not Guarantee Efficiency (r = 0.02):**
   There is virtually no correlation between the number of organizations in a country and average earnings per organization. Smaller, top-performing markets such as the **Netherlands** (7 organizations, $8.24M average) and **China** (47 organizations, $4.41M average) outperform higher-volume markets like **Brazil** (62 organizations, $0.59M average).
3. **Saudi Arabia as a Regional MENA Hub:**
   **Saudi Arabia** holds a prominent regional footprint with **24 organizations**, **$22.89M** in total prize earnings, and an average of **$0.95M** per organization.

## Tools & Workflow
- **Excel:** Data cleaning, deduplication, and initial structuring of raw CSV extracts.
- **BigQuery SQL:** Data modeling, aggregation, and generating clean summary tables.
- **Power BI & DAX:** Statistical modeling (weighted averages, Pearson correlation) and interactive visualization.
- **Figma:** Custom 1280×720 explanatory dashboard UI layout.

## Dashboard
Built as an interactive Power BI report designed in Figma (1280×720) to compare country-level volume against total earnings and per-organization efficiency.

![Dashboard Overview](dashboard.jpg)
