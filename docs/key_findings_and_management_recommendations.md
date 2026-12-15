# Key Findings & Management Recommendations

All figures below were independently recalculated from the supplied CSV using the documented metric definitions. They should still be reconciled with the live PostgreSQL and Power BI outputs before publication. Currency is not specified in the source, so financial values are presented as dataset currency units.

## Overall return performance

- Order lines: **4,286**
- Distinct orders: **3,100**
- Returned orders: **745**
- Returned order lines: **792**
- Ordered units: **6,175**
- Returned units: **1,113**
- Order return rate: **24.03%**
- Unit return rate: **18.02%**
- Estimated refund exposure: **3,816,748.82** dataset currency units

## Q2 — Monthly order cohorts

| Order month | Total orders | Returned orders | Order return rate |
|---|---:|---:|---:|
| 2025-01 | 209 | 52 | 24.88% |
| 2025-02 | 201 | 43 | 21.39% |
| 2025-03 | 196 | 47 | 23.98% |
| 2025-04 | 220 | 52 | 23.64% |
| 2025-05 | 246 | 52 | 21.14% |
| 2025-06 | 223 | 52 | 23.32% |
| 2025-07 | 233 | 45 | 19.31% |
| 2025-08 | 237 | 53 | 22.36% |
| 2025-09 | 285 | 55 | 19.30% |
| 2025-10 | 298 | 73 | 24.50% |
| 2025-11 | 354 | 93 | 26.27% |
| 2025-12 | 398 | 128 | 32.16% |


December 2025 has the highest monthly cohort return rate (**32.16%**); September is the lowest (**19.30%**). Investigate the December cohort by product mix, channel and segment before attributing the increase to seasonality or a specific operational cause.

## Q3 — Category and subcategory performance

### Category level

| Category | Total orders | Returned orders | Order return rate | Returned units | Estimated exposure |
|---|---:|---:|---:|---:|---:|
| Electronics | 906 | 197 | 21.74% | 277 | 1,561,505.56 |
| Fashion | 1,048 | 274 | 26.15% | 392 | 881,162.71 |
| Home & Kitchen | 735 | 122 | 16.60% | 177 | 753,107.28 |
| Sports | 437 | 70 | 16.02% | 102 | 372,666.03 |
| Beauty | 481 | 69 | 14.35% | 95 | 192,333.10 |
| Books | 408 | 48 | 11.76% | 70 | 55,974.14 |


Fashion has the highest order return rate (**26.15%**), while Electronics has the highest estimated exposure (**1,561,505.56**). Return frequency and financial exposure therefore point to different category priorities.

### Subcategory level

| Category | Subcategory | Orders | Returned orders | Order return rate | Unit return rate | Estimated exposure |
|---|---|---:|---:|---:|---:|---:|
| Electronics | Smart Devices | 334 | 76 | 22.75% | 19.29% | 780,955.51 |
| Electronics | Audio | 310 | 65 | 20.97% | 20.38% | 656,312.45 |
| Home & Kitchen | Kitchen | 355 | 65 | 18.31% | 18.22% | 555,672.22 |
| Fashion | Footwear | 371 | 87 | 23.45% | 23.77% | 371,775.94 |
| Fashion | Women's Clothing | 403 | 86 | 21.34% | 20.75% | 264,225.94 |
| Sports | Fitness | 225 | 36 | 16.00% | 16.08% | 251,782.57 |
| Fashion | Men's Clothing | 352 | 105 | 29.83% | 27.40% | 245,160.84 |
| Home & Kitchen | Home Furnishing | 406 | 58 | 14.29% | 14.10% | 197,435.06 |
| Electronics | Mobile Accessories | 302 | 58 | 19.21% | 18.78% | 124,237.59 |
| Sports | Outdoor | 221 | 34 | 15.38% | 14.37% | 120,883.46 |
| Beauty | Personal Care | 234 | 27 | 11.54% | 9.60% | 109,656.02 |
| Beauty | Skin Care | 255 | 42 | 16.47% | 17.53% | 82,677.08 |
| Books | Books | 408 | 48 | 11.76% | 10.94% | 55,974.14 |


Men's Clothing has the highest subcategory order return rate (**29.83%**). Electronics / Smart Devices has the largest subcategory estimated exposure (**780,955.51**). Use the category-to-subcategory matrix to locate where return frequency and exposure are concentrated.

## Q4 — Product-level return risk and exposure

| Product | Returned orders | Order return rate | Estimated exposure | Exposure index |
|---|---:|---:|---:|---:|
| PixelNest Smart Watch | 12 | 26.09% | 267,148.36 | 1.45 |
| HomeSync Wi-Fi Security Camera | 7 | 20.00% | 196,337.51 | 1.17 |
| SonicBay Bluetooth Speaker | 15 | 36.59% | 162,406.24 | 2.35 |
| PulseTech Over-Ear Headphones | 9 | 25.00% | 150,088.47 | 1.65 |
| CookCraft Hand Blender | 8 | 16.67% | 138,474.06 | 1.18 |


The exposure index compares a product's share of portfolio estimated refund exposure with its share of discounted product sales (shipping excluded). An index above 1 means the product's exposure share exceeds its sales share. SonicBay Bluetooth Speaker has the highest return rate among the five products shown (**36.59%**) and an exposure index of **2.35**. PixelNest Smart Watch has the largest absolute estimated exposure among the top five (**267,148.36**).

## Q5 — Channel and customer segment

### Overall sales-channel results

| Sales channel | Returned orders | Total orders | Order return rate |
|---|---:|---:|---:|
| Marketplace | 215 | 806 | 26.67% |
| Mobile App | 250 | 968 | 25.83% |
| Website | 218 | 1,019 | 21.39% |
| Offline Store | 62 | 307 | 20.20% |

### Overall customer-segment results

| Customer segment | Returned orders | Total orders | Order return rate |
|---|---:|---:|---:|
| Consumer | 447 | 1,831 | 24.41% |
| Corporate | 197 | 815 | 24.17% |
| Home Office | 101 | 454 | 22.25% |

### Channel by customer segment (supports Page 1 combined visual)

| Customer segment | Sales channel | Orders | Returned orders | Order return rate |
|---|---|---:|---:|---:|
| Consumer | Marketplace | 499 | 135 | 27.05% |
| Consumer | Mobile App | 579 | 155 | 26.77% |
| Consumer | Website | 588 | 125 | 21.26% |
| Consumer | Offline Store | 165 | 32 | 19.39% |
| Corporate | Marketplace | 197 | 53 | 26.90% |
| Corporate | Mobile App | 256 | 65 | 25.39% |
| Corporate | Offline Store | 88 | 21 | 23.86% |
| Corporate | Website | 274 | 58 | 21.17% |
| Home Office | Marketplace | 110 | 27 | 24.55% |
| Home Office | Mobile App | 133 | 30 | 22.56% |
| Home Office | Website | 157 | 35 | 22.29% |
| Home Office | Offline Store | 54 | 9 | 16.67% |


Marketplace has the highest overall channel return rate (**26.67%**). The segment/channel chart shows how the rate varies across the combined groups. Investigate product mix and order characteristics before recommending channel-specific interventions.

## Q6 — Return timing

- Returned lines with valid delivery and return dates: **792**
- Average return interval: **14.88 days**
- Median return interval: **15 days**
- Minimum / maximum: **1 / 28 days**

### Average return days by category

| Category | Returned lines | Average return days | Median return days |
|---|---:|---:|---:|
| Home & Kitchen | 123 | 15.40 | 15 |
| Beauty | 69 | 15.20 | 15 |
| Sports | 70 | 15.17 | 17 |
| Fashion | 280 | 15.05 | 15 |
| Books | 49 | 14.96 | 17 |
| Electronics | 201 | 14.10 | 14 |


### Return-time distribution

| Return interval | Returned lines | Share of valid returned lines |
|---|---:|---:|
| 1–7 days | 194 | 24.49% |
| 8–14 days | 188 | 23.74% |
| 15–21 days | 202 | 25.51% |
| 22–28 days | 208 | 26.26% |

The distribution is relatively even. The 22–28-day band is the largest, but the observed gap is not sufficient by itself to justify changing return policy.

## Q7 — Discount-related behaviour

### PostgreSQL / CSV line-level rates

| Discount band | Order lines | Returned lines | SQL line return rate | Ordered units | Returned units | Unit return rate |
|---|---:|---:|---:|---:|---:|---:|
| 0% | 545 | 103 | 18.90% | 779 | 152 | 19.51% |
| >0-10% | 1,563 | 260 | 16.63% | 2,260 | 352 | 15.58% |
| >10-20% | 1,544 | 301 | 19.49% | 2,228 | 416 | 18.67% |
| >20-30% | 634 | 128 | 20.19% | 908 | 193 | 21.26% |


Pearson correlation between discount percentage and a binary returned-line indicator is **+0.0333**, an extremely weak positive linear association. This does not establish causation.

**Power BI reconciliation issue:** The supplied PBIX screenshot displays 19.96%, 19.13%, 21.99% and 21.37% for the four discount bands. The SQL line-return-rate definition (`returned order lines / total order lines`) recalculated from the CSV gives 18.90%, 16.63%, 19.49% and 20.19%. Do not publish the dashboard discount values as reconciled until the DAX measure and filter context are checked against Q7.2.

## Management recommendations

1. Prioritise products with high estimated exposure and exposure index above 1 for investigation.
2. Treat Fashion's high return frequency separately from Electronics' higher financial exposure.
3. Investigate Marketplace and Mobile App return patterns, including channel-by-segment differences.
4. Monitor return timing by category; do not infer that late returns are caused by any one operational factor.
5. Treat discount-band results as descriptive. Do not claim that discounts cause returns.
6. Use the dashboard as a monitoring and investigation aid, not as proof of root causes or realised savings.
