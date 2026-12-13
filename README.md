📊 Telecom Customer Churn & Revenue Retention Analysis

👩‍💻 About Me

Shrishti Rana — Aspiring Data Analyst
🔗 LinkedIn: linkedin.com/in/shrishti-rana-58517b2a7

📊 Project Overview

This project analyzes telecom customer subscription, service usage, and billing data to understand customer churn behaviour, revenue at risk, contract performance, payment method impact, and tenure retention trends.
The project uses Python, MySQL, and Power BI to perform data cleaning, feature engineering, exploratory data analysis (EDA), SQL-based business querying, and interactive executive dashboard visualization.

🎯 Objectives

• Analyze overall customer churn rate and monthly recurring revenue (MRR) lost
• Understand customer churn behaviour across contract types and tenure cohorts
• Identify high-value, at-risk customers for targeted retention campaigns
• Analyze internet service types and add-on service impact on retention
• Evaluate payment method and billing preference patterns
• Build an interactive Power BI dashboard with custom DAX measures

📁 Project Structure

Show Code
Download diagram SVG

📌 Dataset

The dataset contains 7,043 telecom customer records across 21 original fields (plus engineered features) and includes:
• customerID — Unique customer identifier
• gender, SeniorCitizen, Partner, Dependents — Customer demographics
• tenure & Tenure_Group — Months with the company and engineered tenure cohorts
• PhoneService, MultipleLines, InternetService — Core telecom subscriptions
• OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies — Add-on services (Total_Services count)
• Contract, PaperlessBilling, PaymentMethod — Billing and contract details
• MonthlyCharges, TotalCharges — Customer billing amounts
• Churn & Churn_Flag — Target churn indicator

🛠️ Tools & Technologies

Tool	Purpose
Python
	Data cleaning, feature engineering, and exploratory analysis
Pandas & NumPy
	Data manipulation, type conversion, and missing value handling
Matplotlib & Seaborn
	Statistical EDA visualizations and distribution plots
MySQL
	Relational database querying, cohort segmentation, and KPI views
Power BI
	Interactive executive dashboard and DAX measures


🔍 Analysis Performed


Python (Google Colab)

The raw dataset was loaded and cleaned using Pandas. Data preparation included converting TotalCharges to numeric format (handling blank values for zero-tenure customers), encoding binary flags (Churn_Flag), and engineering business features (Tenure_Group and Total_Services).
The exploratory analysis includes:
• Overall churn distribution and class balance
• Contract type vs. churn comparison
• Monthly charges density distribution (Churned vs. Retained)
• Tenure distribution and outlier analysis across customer segments

SQL (MySQL)

MySQL was used to structure the cleaned dataset and perform analytical queries:
• Overall churn rate and monthly recurring revenue (MRR) loss calculation
• Churn rate segmentation by contract type and tenure cohort
• Internet service and tech support impact analysis
• Payment method and paperless billing risk evaluation
• High-value at-risk customer identification using CTEs and window functions (NTILE, RANK)

Power BI

An interactive dashboard was created using custom DAX measures to visualize:
• Total Customers (7,043), Churned Customers (1,869), Churn Rate (26.54%), and Monthly Revenue Lost ($139.13K)
• Churn Rate % by Contract Type
• Total Customers & Churn across Tenure Groups
• Monthly Revenue Lost by Internet Service
• Churn Rate % by Payment Method
• Actionable High-Value At-Risk Customer Retention List

📊 Power BI Dashboard

Dashboard Preview
![Telecom Churn Dashboard](images/telecom_churn_dashboard.png)

💡 Key Business Insights

• Overall Churn & Revenue Impact: 26.54% of customers churned (1,869 users), resulting in $139.13K in lost monthly recurring revenue.
• Contract Type Risk: Month-to-month subscribers churn at 42.71%, compared to just 11.27% for 1-year and 2.83% for 2-year contracts.
• Internet Service Revenue Loss: Fiber optic users account for 82.2% ($114.4K) of total lost monthly revenue despite higher monthly charges.
• Payment Method Friction: Customers paying via Electronic check have the highest churn rate at 45.29%, significantly higher than automatic bank transfer (16.71%) or credit card (15.24%).
• Early-Tenure Vulnerability: Customers in their first 0–1 year represent the highest churn risk group before long-term loyalty stabilizes.

🚀 Actionable Recommendations

1. Contract Upgrade Incentives: Offer targeted 10–15% loyalty discounts or complimentary security add-ons to migrate high-spend Month-to-month Fiber optic users onto 1-year contracts.
2. Auto-Pay Adoption Campaign: Provide a small recurring bill credit to encourage Electronic check users to switch to automatic bank transfer or credit card payments.
3. First-Year Onboarding & Tech Support: Proactively bundle Tech Support and run 90-day onboarding check-ins for new Fiber optic subscribers during their first 12 months.

📝 Project Outcome

The project demonstrates an end-to-end data analytics workflow:
Raw Data → Data Cleaning & Feature Engineering (Python) → Exploratory Analysis → SQL Querying (MySQL) → Interactive Power BI Dashboard
It showcases how combining Python, SQL, and Power BI transforms raw customer subscription records into clear, revenue-focused retention strategies.

📬 Connect With Me

• Shrishti Rana — Aspiring Data Analyst
• 🔗 LinkedIn: https://www.linkedin.com/in/shrishti-rana-58517b2a7/
• 💻 GitHub: https://github.com/ranashrishti3171-boop

📌 Note

This project is created for educational and portfolio purposes.
