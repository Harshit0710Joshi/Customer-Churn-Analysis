import pandas as pd
from sqlalchemy import create_engine

# PostgreSQL connection
engine = create_engine(
    "postgresql+psycopg2://postgres:your_password@localhost:5432/customer_churn"
)

# Load clean churn data
query = "SELECT * FROM clean_churn_data"
df = pd.read_sql(query, engine)

print(df.head())
print(df.shape)
