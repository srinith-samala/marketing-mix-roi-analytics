# 🚀 Marketing Mix ROI & Attribution Analysis

Most companies shift budget toward high-ROI channels.
But high ROI does not always scale.

This project analyzes marketing channel performance, attribution bias, and simulates budget reallocation to understand how revenue responds when spend moves toward high-ROI channels.

## 📊 Project Overview
This project builds an end-to-end marketing analytics solution using SQL and Power BI to:

- Evaluate channel performance (Revenue, Spend, ROI)
- Compare attribution models (Last-touch vs Linear)
- Identify attribution bias
- Simulate budget reallocation using a what-if model
- Support data-driven marketing decisions

## 📌 Dashboard Breakdown

### 1️⃣ Channel Performance & ROI Analysis
- Identifies high-ROI channels (Email, Referral)
- Compares revenue vs spend
- Highlights the gap between efficiency (ROI) and spend volume

### 2️⃣ Attribution Analysis
- Compares Last-touch vs Linear attribution
- Reveals overvaluation of closing channels (Email, Referral)
- Identifies undervalued assist channels (Paid Search, Social Media)

### 3️⃣ Budget Optimization (What-if Simulation)
- Moves a share of Paid Search and Social Media spend to Email and Referral (total budget unchanged)
- Evaluates the impact on total revenue
- Shows how gains taper off as the shift grows

## 🔥 Key Insights
- Email & Referral deliver very high ROI on low spend
- Paid Search holds the largest share of spend (~70%) and traffic, but has a low ROI
- Last-touch attribution overvalues closing channels and undervalues assist channels
- The simulation shows ~11–36% revenue gains from shifting spend toward high-ROI channels, with each additional shift adding less

## 🎯 Business Recommendation
Start with a partial reallocation (~10–15%) and validate it with a controlled test (for example, an A/B or geo test) before scaling, because the largest gains per unit of budget come from the early shifts.

## 📈 Business Impact
- Quantifies the potential revenue upside of reallocating budget toward high-ROI channels (~11–36% under stated assumptions)
- Shows that gains taper, supporting a gradual rollout instead of a large one-time shift
- Highlights how attribution choice changes the perceived value of channels

## 🛠 Tools & Technologies
- Power BI — Dashboard & Visualization
- SQL (MySQL) — Data Analysis
- DAX — Measures & What-if Simulation
- CSV Dataset — Synthetic Marketing Data

## 📸 Dashboard Preview
### Channel Performance
### Attribution Analysis
### Budget Optimization

## ⚠️ Model Assumptions & Limitations
- The dataset is synthetic, so the patterns reflect how it was generated, not real market behavior
- Each session has a single channel, so "last-touch" is revenue by the converting session's channel and "linear" allocates revenue by session share (not full multi-touch journeys)
- Simulation: the shift is the share of Paid Search + Social spend moved to Email + Referral; total budget stays the same
- Diminishing returns are assumed (revenue elasticity of 0.5 for Email/Referral and 0.9 for other channels). These are assumptions, not values measured from the data
- Results depend on these assumptions and should be validated with a real controlled test

## 🔍 Key Takeaway
Shifting budget toward high-ROI channels can raise revenue, but returns diminish as the shift grows. A gradual, tested reallocation is safer than an aggressive one.

## 📬 Connect with Me
LinkedIn: https://www.linkedin.com/in/srinith-samala