# Marketing Mix ROI & Attribution Analysis

An end-to-end marketing analytics project using SQL and Power BI to evaluate channel performance, examine attribution differences and simulate budget reallocation under diminishing returns.

The analysis explores a central business question.

**How can a company improve marketing revenue by reallocating its existing budget without increasing total spend?**

## 1. Project Overview

This project analyzes 50,000 synthetic marketing sessions across five acquisition channels to:

- Evaluate revenue, marketing spend, ROI and conversion rates.
- Compare last-touch attribution with a session-share allocation benchmark.
- Identify differences in how revenue is credited across channels.
- Simulate budget reallocation using a DAX-based what-if model.
- Recommend a controlled budget reallocation strategy.

## 2. Tools & Technologies

| Tool | Purpose |
|------|---------|
| SQL (MySQL) | Data exploration, aggregation and channel analysis |
| Power BI | Interactive dashboards and visualization |
| DAX | KPI calculations and what-if simulations |
| CSV | Synthetic marketing dataset |

## 3. Dataset Overview

| Metric | Value |
|--------|------:|
| Total Sessions | 50,000 |
| Marketing Channels | 5 |
| Total Revenue | 181,122.26 |
| Total Marketing Spend | 53,352.48 |
| Overall ROI | 239% |

The dataset includes session-level information covering acquisition channels, conversions, order values, marketing costs and customer characteristics.

## 4. Dashboard & Analysis

### 4.1 Channel Performance & ROI Analysis

![Channel Performance Dashboard](images/image1.png)

Evaluates marketing efficiency and revenue contribution across acquisition channels.

| Channel | Revenue | Spend | ROI |
|---------|--------:|------:|----:|
| Email | 53,519.89 | 2,983.68 | 1,693.75% |
| Organic | 50,367.43 | 0.00 | N/A |
| Paid Search | 39,045.76 | 37,445.58 | 4.27% |
| Referral | 28,297.11 | 3,960.89 | 614.41% |
| Social Media | 9,892.07 | 8,962.33 | 10.37% |

#### Key Findings

- Email generates the highest revenue and ROI across all paid channels.
- Referral delivers a strong ROI of approximately 614% despite relatively low spend.
- Paid Search accounts for approximately 70% of total marketing spend and 30% of sessions.
- Organic contributes substantial revenue without recorded direct acquisition costs.
- High historical ROI on low spending does not guarantee equivalent returns at higher budgets.

### 4.2 Attribution Analysis

![Attribution Analysis Dashboard](images/image2.png)

Examines how alternative revenue allocation methods affect the perceived contribution of marketing channels.

The analysis compares two approaches.

- **Last-touch attribution** credits revenue to the channel associated with the converting session.
- **Alternative allocation benchmark** redistributes revenue to evaluate how channel contributions change under different attribution assumptions.

#### Key Findings

- Email and Referral receive higher revenue credit under the last-touch approach.
- Paid Search and Social Media receive greater credit under the alternative allocation shown in the dashboard.
- Marketing decisions based exclusively on last-touch revenue may overlook potential supporting channel contributions.

The comparison illustrates the sensitivity of channel performance to attribution methodology.

### 4.3 Budget Optimization & What-If Simulation

![Budget Optimization Dashboard](images/image3.png)

An interactive DAX-based simulation evaluates the potential revenue impact of reallocating marketing spend.

The model:

- Reduces spending on Paid Search and Social Media.
- Redistributes the released budget to Email and Referral.
- Maintains the existing total marketing budget.
- Applies diminishing returns to estimate incremental revenue.
- Keeps Organic revenue unchanged.

#### Simulation Results

| Budget Shift | Projected Revenue Growth |
|-------------:|-------------------------:|
| 10% | 10.73% |
| 15% | 15.07% |
| 20% | 18.96% |
| 30% | 25.71% |
| 40% | 31.44% |
| 50% | 36.41% |

The simulation projects approximately **11–36% revenue growth** across the tested 10–50% budget reallocation scenarios.

Incremental revenue gains decrease as the size of the budget shift increases.

## 5. Business Recommendations

### Test a 10–15% Budget Reallocation

Begin with a controlled reduction in Paid Search and Social Media spending and redistribute the released budget toward Email and Referral.

The model projects approximately 10.7–15.1% revenue growth within this initial testing range.

### Validate Channel Scalability

Use controlled experiments, such as A/B tests or geographic holdout tests, to assess whether incremental spending produces the projected revenue gains.

### Monitor Marketing Performance

Track the following metrics before expanding the reallocation:

- Incremental revenue
- Return on investment
- Conversion rate
- Customer acquisition cost
- Customer acquisition volume
- Marginal return on additional spend

### Review Attribution Assumptions

Evaluate channel performance using multiple attribution approaches before making significant budget decisions.

## 6. Model Assumptions & Limitations

- The dataset is synthetic and does not represent observed commercial business performance.
- Each session contains a single acquisition channel, limiting customer journey reconstruction.
- The SQL session-share allocation serves as a simplified attribution benchmark.
- True multi-touch attribution would require customer-level journeys containing multiple marketing touchpoints.
- The simulation reallocates a percentage of combined Paid Search and Social Media spend.
- The total marketing budget remains constant.
- Email and Referral use an assumed revenue elasticity of 0.5.
- Paid Search and Social Media use an assumed revenue elasticity of 0.9.
- These elasticity assumptions are scenario parameters and have not been statistically estimated from the dataset.
- Projected revenue improvements require experimental validation before implementation.

## 7. Business Value

- Identified substantial differences in marketing efficiency across five acquisition channels.
- Quantified the potential revenue impact of alternative budget allocation strategies.
- Demonstrated how attribution assumptions influence channel evaluation.
- Developed an interactive decision-support tool for evaluating marketing investment scenarios.
- Recommended a phased testing strategy to manage scalability and revenue risk.

## 8. Repository Structure

- `data/` — Marketing dataset
- `sql/` — SQL analysis queries
- `powerbi/` — Interactive Power BI dashboard
- `images/` — Dashboard screenshots
- `README.md` — Project documentation

## 9. Key Takeaway

Marketing budget allocation requires balancing historical ROI, acquisition volume and channel scalability.

Under the stated assumptions, reallocating existing marketing spend toward Email and Referral could generate approximately 11–36% additional revenue. A controlled initial reallocation of 10–15% provides a practical starting point for validating the model.

---

## Author

**Srinith Samala**

[LinkedIn](https://www.linkedin.com/in/srinith-samala/) |
[Portfolio](https://srinith.me/) |
[GitHub](https://github.com/srinith-samala)git