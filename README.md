# 📊 Telecom Customer Churn & Revenue Retention Analysis

<p align="center">
  <img src="https://img.shields.io/badge/Python-Analysis-blue?logo=python" />
  <img src="https://img.shields.io/badge/MySQL-SQL-orange?logo=mysql" />
  <img src="https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi" />
</p>

## 👩‍💻 About Me
**Shrishti Rana** | Aspiring Data Analyst

🔗 [LinkedIn](https://www.linkedin.com/in/shrishti-rana-58517b2a7/) | [GitHub](https://github.com/ranashrishti3171-boop)

## 📌 Project Overview

An end-to-end data analytics project focused on analyzing telecom customer churn, identifying revenue loss, and understanding customer retention patterns using **Python, MySQL, and Power BI**.

## 🎯 Objectives

- Analyze customer churn rate and monthly revenue loss.
- Identify churn patterns across contracts and tenure groups.
- Evaluate payment methods and internet services impact on churn.
- Identify high-value customers at risk of churning.
- Build an interactive Power BI dashboard.

## 📁 Project Structure

```text
telecom-customer-churn-analysis/
│
├── dataset/
├── python/
├── sql/
├── powerbi/
├── images/
│   └── telecom_churn_dashboard.png
│
└── README.md
```

## 📊 Dataset

- **7,043** customer records
- **21** original columns
- Customer demographics, tenure, services, contracts, billing, and churn information.
- Additional engineered features: `Churn_Flag`, `Tenure_Group`, and `Total_Services`.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning & EDA |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| MySQL | SQL analysis & business queries |
| Power BI | Interactive dashboard |
| DAX | Custom KPI measures |

## 🔍 Analysis Performed

**Python**
- Data cleaning and missing value handling.
- Data type conversion and feature engineering.
- Churn distribution and contract analysis.
- Monthly charges and tenure analysis.

**MySQL**
- Overall churn rate and revenue loss.
- Churn analysis by contract and tenure.
- Internet service and payment method analysis.
- High-value at-risk customer identification using CTEs and window functions.

**Power BI**
- Interactive dashboard with custom DAX measures.
- KPI cards and customer segmentation.
- Churn and revenue loss analysis.
- High-value at-risk customer retention list.

## 📈 Dashboard Preview

![Telecom Churn Dashboard](images/telecom_churn_dashboard.jpeg)

## 💡 Key Business Insights

| Metric | Result |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Churn Rate | 26.54% |
| Monthly Revenue Lost | $139.13K |

**Key Findings:**

- **Contract Risk:** Month-to-month customers have the highest churn rate (42.71%), compared to 11.27% for one-year and 2.83% for two-year contracts.
- **Revenue Loss:** Fiber optic customers contribute approximately $114.4K (82.2%) of lost monthly revenue.
- **Payment Method:** Electronic check users have the highest churn rate (45.29%).
- **Tenure:** Customers in their first year are more vulnerable to churn.

## 🚀 Business Recommendations

1. **Contract Upgrades:** Offer targeted loyalty discounts to encourage month-to-month customers to switch to longer-term contracts.
2. **Auto-Pay Adoption:** Incentivize electronic check users to switch to automatic payment methods.
3. **Customer Retention:** Improve first-year onboarding and provide proactive technical support.

## 📌 Project Outcome

Successfully completed an end-to-end data analytics workflow:

**Raw Data → Python Data Cleaning → EDA → MySQL Analysis → Power BI Dashboard → Business Insights**

Demonstrates practical skills in Python, SQL, Power BI, data visualization, KPI development, and business analysis.

## 📬 Connect With Me

- **LinkedIn:** [Shrishti Rana](https://www.linkedin.com/in/shrishti-rana-58517b2a7/)
- **GitHub:** [ranashrishti3171-boop](https://github.com/ranashrishti3171-boop)

---

⭐ *If you find this project interesting, feel free to explore the repository!*

*Note: This project is created for educational and portfolio purposes.*
