import pandas as pd
from sqlalchemy import create_engine
import matplotlib.pyplot as plt


engine = create_engine(
    "postgresql+psycopg2://postgres:rauf0305@localhost:5432/shop_analytics"
)

query = """
SELECT sale_date, total_amount
FROM sales;
"""

df = pd.read_sql(query, engine)



df['sale_date'] = pd.to_datetime(df['sale_date'])

df = df.set_index('sale_date')



daily_sales = df.resample('D').sum()


daily_sales['cumulative'] = (
    daily_sales['total_amount'].cumsum()
)




daily_sales['rolling_avg'] = (
    daily_sales['total_amount'].rolling(7).mean()
)




fig, axes = plt.subplots(
    2,
    1,
    figsize=(14, 10)
)



axes[0].bar(
    daily_sales.index,
    daily_sales['total_amount'],
    label='Дневная выручка'
)

axes[0].plot(
    daily_sales.index,
    daily_sales['rolling_avg'],
    label='Среднее за 7 дней'
)

axes[0].set_title("Продажи по дням")
axes[0].set_xlabel("Дата")
axes[0].set_ylabel("Выручка")
axes[0].legend()



axes[1].plot(
    daily_sales.index,
    daily_sales['cumulative'],
    label='Накопительная выручка'
)

axes[1].fill_between(
    daily_sales.index,
    daily_sales['cumulative'],
    alpha=0.3
)

axes[1].set_title("Накопительный итог")
axes[1].set_xlabel("Дата")
axes[1].set_ylabel("Выручка")
axes[1].legend()



plt.tight_layout()

plt.savefig("dashboard.png")

plt.show()
