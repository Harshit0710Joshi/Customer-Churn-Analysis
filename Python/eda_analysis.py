import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:your_password@localhost:5432/customer_churn"
)

df = pd.read_sql("SELECT * FROM clean_churn_data", engine)

# Dataset info
print(df.info())

# Statistical summary
print(df.describe())

# Missing values
print(df.isnull().sum())

# Churn count
print(df["churn_label"].value_counts())

# Churn percentage
print(df["churn_label"].value_counts(normalize=True) * 100)

contract_churn = (
    df.groupby("contract")["churn_label"]
    .value_counts(normalize=True)
    .unstack() * 100
)

print(contract_churn)

df.groupby("churn_label")["tenure_months"].mean()

df.groupby("churn_label")["monthly_charges"].mean()
