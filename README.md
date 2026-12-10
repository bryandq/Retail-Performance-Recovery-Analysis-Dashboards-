# Retail-Performance-Recovery-Analysis-Dashboards

TLDR: An end-to-end diagnostic of why an electronics retailer's revenue fell 49.1% in a single year (2019 → 2020). SQL (T-SQL) is used to decompose revenue into Orders × AOV, segment new vs. returning customers, and compare markets, store formats and categories. Mode Analytics dashboards take a business reader from the headline decline to its root cause, and each finding is mapped to a recommendation.

Tech stack: SQL (T-SQL) · Looker Studio · Figma (portfolio cover visuals)

# 1. Overview

- Business context: An electronics and technology retailer with 66 physical stores and 1 online channel across North America, Europe and Australia. Stores fall into four formats: Flagship, Mall Center, Standard and Compact (my own classification).

- From 2016 to 2019 the business grew strongly, with its best year in 2018 (+72.32%). Revenue peaked at $18.3M in 2019, but growth had already slowed to +42.81%. Q1 2020 started well at $5M, higher than Q1 2019, yet the full year closed at roughly $9M, down 49.1% year over year.

Business questions:

- Where did the decline come from: fewer orders, smaller orders, or thinner margins?
- Which customers stopped buying?
- Which markets, store formats and product categories were hit hardest, and which held up?
- What actions follow from the answers?

# 2. Approach

Step	What I did	Result

1. Decompose revenue	Split Revenue = Orders × Average Order Value (AOV) with multi-step SQL	AOV fell only 0.3% and margin held at 58.61%. The driver was order volume, which dropped sharply from May 2020, the same period Covid-19 spread worldwide. That timing is a likely factor, not a proven cause.

1. Find who stopped buying	Knowing orders fell was not actionable, so I split customers into new vs. returning	New customers collapsed; returning customers held up far better.

4. Find where it hurt	Broke the decline down by market, store format and product category, comparing 2019 against 2020	Losses were uneven across markets and formats, but acquisition was weak in every category.

5. Turn findings into actions	Mapped each finding to a recommendation	The dashboard answers "what should we do", not only "what happened"

Revenue bridge logic (SQL): for any two consecutive years, the change in revenue is split exactly into two effects:

- AOV effect = (AOV_next − AOV_base) × Orders_next
- Order effect = (Orders_next − Orders_base) × AOV_base

The same year-over-year logic is applied by country (revenue, share of total, growth, order count), so the year filter on the dashboard drives every comparison.

# 3. Key Findings

- The problem is new customers, not existing ones
- New customers fell from 2,832 to 947 (-66.6%).
- Returning customers fell from 3,665 to 2,921 (-20.3%).
- Orders from new customers dropped 72.3%, versus 32.3% for returning customers.
Markets reacted differently
Market	Finding
United States	Largest absolute loss, about $2.9M (-47.05% from roughly $6.3M). Kept returning customers best (-16.98%) but lost 72.85% of new ones.
Germany	Steepest percentage drop (-59.01% revenue), losing both new customers (-76.19%) and returning customers (-31.49%).
Italy, Australia, UK, Netherlands	All above -50% revenue.
France	Most resilient (-32.52% revenue), with returning customers up 3.57%.
Store formats
Flagship (-72.27%) and Mall Center (-69.85%) lost the most new customers, since both depend on foot traffic that distancing rules disrupted.
Standard stores retained returning customers best (-29.61%).
Buying behavior
Netherlands: revenue (-51.52%) fell faster than orders (-46.09%), so customers still bought but spent less per order.
United States: revenue and orders fell about equally (around -47%), so average basket size held.
Categories
New-customer losses were between 69% and 76% in every category, which points to a system-wide acquisition problem, not a single weak product line.
Home appliances was the alarm case: new customers -75.12% and returning customers -48.62%.

# 4. Recommendations

- Focus on priority markets: protect and retain existing customers in the US, and expand the Compact store model in France.
- Shift the business model: invest in online and omnichannel sales to reduce dependence on physical stores.
- Optimize cost: downsize or close underperforming stores in Germany and Italy.
- Prioritize categories: recover home appliances and audio, protect computers, keep entertainment for cash flow, and use phones to maintain purchase frequency.
# 5. The Dashboards

Three Looker Studio pages, built so a business reader can move from the headline to the cause:

- Executive Overview: KPIs (revenue, gross profit, margin, AOV, orders, customers) with a year filter, the exact decline point from 2019 to 2020, and new vs. returning customer trends.

- Market Analysis: revenue shift, customer loss and order decline by market, plus store segment and customer acquisition across countries.

- Category Performance: product revenue shift, revenue growth by category, and customer loss by product.

# 6. Limitations
- The May 2020 timing aligns with the spread of Covid-19, but the analysis shows correlation, not proven causation.

- Store formats (Flagship, Mall Center, Standard, Compact) are my own classification, not a field from the source data.

# 7. Key Learnings

My first conclusion, that fewer orders caused the revenue drop, was correct but too broad: it told the business what happened, not what to do. Going deeper into customer type, market, store format and category turned one general finding into specific actions. It taught me to keep asking "so what can the business do?" before stopping an analysis.

Links
Dashboard: [https://datastudio.google.com/reporting/4be4d1fc-4ec0-49d9-bde3-86e9aa0e7cfc]

Author: Doan Quoc Huy 
