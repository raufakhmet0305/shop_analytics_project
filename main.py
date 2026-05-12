import pandas as pd
from sqlalchemy import create_engine
import matplotlib.pyplot as plt


# ============================================
# 1. Подключение к PostgreSQL
# ============================================


engine = create_engine(
    "postgresql+psycopg2://postgres:rauf0305@localhost:5432/shop_analytics"
)


# ============================================
# 2. Загрузка данных из БД
# ============================================

query = """
SELECT sale_date, total_amount
FROM sales;
"""

df = pd.read_sql(query, engine)


# ============================================
# 3. Подготовка данных
# ============================================

# Преобразуем в формат даты
df['sale_date'] = pd.to_datetime(df['sale_date'])

# Делаем дату индексом
df = df.set_index('sale_date')


# ============================================
# 4. Ежедневная выручка
# ============================================

daily_sales = df.resample('D').sum()


# ============================================
# 5. Накопительный итог
# ============================================

daily_sales['cumulative'] = (
    daily_sales['total_amount'].cumsum()
)


# ============================================
# 6. Скользящее среднее за 7 дней
# ============================================

daily_sales['rolling_avg'] = (
    daily_sales['total_amount'].rolling(7).mean()
)


# ============================================
# 7. Построение dashboard
# ============================================

fig, axes = plt.subplots(
    2,
    1,
    figsize=(14, 10)
)


# ============================================
# Верхний график
# ============================================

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


# ============================================
# Нижний график
# ============================================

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


# ============================================
# Сохранение
# ============================================

plt.tight_layout()

plt.savefig("dashboard.png")

plt.show()