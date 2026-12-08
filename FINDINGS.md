- **Revenue growth slowed sharply:** June recorded R2,683, only 1.90% above May, while signups fell from four to one ([Q1, Q16](analysis.sql)).
- **Premium contributed half of receipts:** R5,373, or 50.30% of total recorded revenue, came from Premium subscribers ([Q6](analysis.sql)).
- **Early engagement deserves testing:** none of the five first-week viewers were marked cancelled, compared with five of fifteen other users. This is an association, not proof of an effect ([Q20](analysis.sql)).

## Growth

The January–June extract shows expansion followed by a weaker final month. Signups were **3 in January, 4 each month from February through May, and 1 in June**. June's decrease of three follows three months of no change ([Q1, Q15](analysis.sql)). This warrants investigating acquisition, while a single low month cannot establish a future decline.

Cumulative recorded revenue increased from **R447 in January to R10,681 by June** ([Q14](analysis.sql)). The running total measures accumulated receipts; monthly changes show the pace of expansion. Both signups and revenue growth weakened in June, so the larger cumulative balance should not obscure that slowdown ([Q14–Q16](analysis.sql)).

## Revenue

Monthly payment totals and changes show steadily declining percentage growth ([Q2, Q16](analysis.sql)):

| Month | Recorded revenue | Change from prior month |
|---|---:|---:|
| January | R447 | Not applicable |
| February | R1,093 | 144.52% |
| March | R1,689 | 54.53% |
| April | R2,136 | 26.47% |
| May | R2,633 | 23.27% |
| June | R2,683 | 1.90% |

Premium generated **R5,373 (50.30%)**, Standard **R3,427 (32.09%)**, and Basic **R1,881 (17.61%)** ([Q6](analysis.sql)). Premium is the largest revenue contributor in this sample; these totals alone cannot establish profitability without costs.

Payments represent paid-month markers. Their first-of-month dates should not be read as exact transaction timestamps. Plan revenue uses each user's recorded plan because historical plan changes are unavailable ([Q2, Q6](analysis.sql)).

## Engagement

**Ocean Deep** leads with **13 plays (10.83%)**, followed by **Jozi Beats with 12 (10.00%)** and **The Last Goal with 11 (9.17%)** ([Q9, Q12](analysis.sql)). Aggregating Q12's show-level plays by genre gives **Thriller 33 (27.50%)**, **Drama 31 (25.83%)**, **Comedy 29 (24.17%)**, and **Documentary 27 (22.50%)**. The most popular individual title therefore belongs to a different genre from the overall genre leader ([Q12](analysis.sql)).

Plan engagement leaders are **Palesa Moloi: 400 minutes, Premium; Fatima Bello: 362, Standard; and Lerato Mokoena: 166, Basic** ([Q11](analysis.sql)). These are accumulated viewing minutes, so differences in subscription duration affect comparisons. Plays measure viewing events rather than unique viewers or completed shows ([Q9, Q11](analysis.sql)).

## Retention

January has **2 of 3 users active (66.7%)**. February through May each have **3 of 4 active (75.0%)**. June has **1 of 1 active (100.0%)**, making it numerically highest and January lowest ([Q18, Q19](analysis.sql)). These are snapshot active shares: newer cohorts have had less time to cancel. June's single subscriber provides little evidence of superior retention.

Q20 defines first-week activation as any view from signup through the following seven-day interval, excluding its endpoint. All **20 users** have a complete activation window within the June coverage. The **5 activated users have 0 cancellations (0%)**; the **15 others have 5 (33.33%)** ([Q20](analysis.sql)). Cancellation follow-up remains unequal, and the small groups cannot establish that activation prevents cancellation. Missing views describe this extract, not necessarily lifetime inactivity.

## Recommendation

**Test a guided first-week viewing experience**, using popular titles as discovery options ([Q9, Q20](analysis.sql)). Randomly assign new subscribers to the experience or a control group. Compare first-week activation and cancellation over an equal follow-up period before expanding the intervention. This converts the observed association into a testable retention hypothesis. Investigate June's acquisition slowdown alongside the experiment, using campaign and conversion data to explain the signup decrease ([Q15](analysis.sql)).
