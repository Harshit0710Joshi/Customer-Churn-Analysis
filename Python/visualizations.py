import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:your_password@localhost:5432/customer_churn"
)

df = pd.read_sql("SELECT * FROM clean_churn_data", engine)

sns.set_style("whitegrid")

# 1. Churn Distribution
plt.figure(figsize=(6,4))
sns.countplot(x="churn_label", data=df)
plt.title("Churn Distribution")
plt.xlabel("Churn")
plt.ylabel("Customer Count")
plt.show()

# 2. Churn by Contract
plt.figure(figsize=(8,5))
sns.countplot(x="contract", hue="churn_label", data=df)
plt.title("Churn by Contract Type")
plt.xlabel("Contract")
plt.ylabel("Count")
plt.show()

# 3. Monthly Charges vs Churn
plt.figure(figsize=(8,5))
sns.boxplot(x="churn_label", y="monthly_charges", data=df)
plt.title("Monthly Charges vs Churn")
plt.xlabel("Churn")
plt.ylabel("Monthly Charges")
plt.show()

# 4. Tenure vs Churn
plt.figure(figsize=(8,5))
sns.boxplot(x="churn_label", y="tenure_months", data=df)
plt.title("Tenure vs Churn")
plt.xlabel("Churn")
plt.ylabel("Tenure (Months)")
plt.show()
